import React, { useState } from "react";
import { motion } from "framer-motion"; 
import { Card, CardContent } from "@/components/ui/card"; 
import { Button } from "@/components/ui/button"; 
import { Heart, MessageCircle, Star } from "lucide-react";

// --- PERSONAGENS --- const characters = { you: { name: "Tão Xu", bio: "Estudante da Hollywood Arts ✨ Cantora em treinamento 🎤 Melhor amiga do caos 💖", theme: "from-pink-500 via-purple-500 to-fuchsia-600", }, tori: { name: "Tori Vega", bio: "Sempre pronta para cantar 🎶✨", }, jade: { name: "Jade West", bio: "Não me irrita.", }, cat: { name: "Cat Valentine", bio: "Eu amo cupcakes!!! 🧁💕", }, andre: { name: "Andre Harris", bio: "Compondo algo incrível provavelmente 🎹", }, robbie: { name: "Robbie Shapiro", bio: "Rex diz oi.", }, };

// --- POSTS INICIAIS ESTILO 2010 --- const initialPosts = [ { id: 1, author: "cat", content: "Tãooooo vamos comer cupcake depois da aula??? 💕", likes: 12 }, { id: 2, author: "jade", content: "Se alguém tocar na minha tesoura cenográfica eu juro...", likes: 8 }, { id: 3, author: "tori", content: "Ensaio hoje às 16h! Tão você vem né? 🎤✨", likes: 15 }, ];

export default function TheSlapProfile() { const [activeProfile, setActiveProfile] = useState("you"); const [posts, setPosts] = useState(initialPosts); const [newPost, setNewPost] = useState("");

const handlePost = () => { if (!newPost.trim()) return; const post = { id: Date.now(), author: activeProfile, content: newPost, likes: 0, }; setPosts([post, ...posts]); setNewPost(""); };

const handleLike = (id) => { setPosts( posts.map((post) => post.id === id ? { ...post, likes: post.likes + 1 } : post ) ); };

const profile = characters[activeProfile];

return ( <div className={min-h-screen bg-gradient-to-br ${characters.you.theme} p-6}> <div className="max-w-5xl mx-auto space-y-6">

{/* NAV ESTILO 2010 */}
    <div className="flex flex-wrap gap-2 justify-center">
      {Object.keys(characters).map((key) => (
        <Button
          key={key}
          onClick={() => setActiveProfile(key)}
          className="rounded-2xl shadow-lg"
        >
          {characters[key].name}
        </Button>
      ))}
    </div>

    {/* PERFIL */}
    <motion.div initial={{ opacity: 0 }} animate={{ opacity: 1 }}>
      <Card className="rounded-2xl shadow-2xl border-4 border-white">
        <CardContent className="p-6 text-center">
          <div className="text-3xl font-extrabold">{profile.name}</div>
          <div className="italic mt-2">{profile.bio}</div>
          <div className="mt-3 flex justify-center gap-4 text-sm">
            <div><Star size={16}/> 12.4K fãs</div>
            <div>Hollywood Arts 🎭</div>
          </div>
        </CardContent>
      </Card>
    </motion.div>

    {/* NOVO POST (SÓ VOCÊ) */}
    {activeProfile === "you" && (
      <Card className="rounded-2xl shadow-xl border-2 border-white">
        <CardContent className="p-4 space-y-3">
          <textarea
            className="w-full p-2 rounded-xl text-black"
            placeholder="O que está acontecendo na Hollywood Arts?"
            value={newPost}
            onChange={(e) => setNewPost(e.target.value)}
          />
          <Button onClick={handlePost} className="w-full rounded-2xl">
            Postar no TheSlap ✨
          </Button>
        </CardContent>
      </Card>
    )}

    {/* FEED */}
    <div className="space-y-4">
      {posts.map((post) => (
        <Card key={post.id} className="rounded-2xl shadow-lg border-2 border-white">
          <CardContent className="p-4 space-y-2">
            <div className="font-bold">{characters[post.author].name}</div>
            <div>{post.content}</div>
            <div className="flex items-center gap-4 text-sm">
              <button
                onClick={() => handleLike(post.id)}
                className="flex items-center gap-1"
              >
                <Heart size={16} /> {post.likes}
              </button>
              <div className="flex items-center gap-1">
                <MessageCircle size={16} /> Comentar
              </div>
            </div>
          </CardContent>
        </Card>
      ))}
    </div>
  </div>
</div>

); }
