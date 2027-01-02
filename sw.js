/* Keeps a copy of the page so it opens without internet. Online, the newest version always comes first. */
const C='board-games-v4.5';
self.addEventListener('install',e=>e.waitUntil(caches.open(C).then(c=>c.add(new Request('./',{cache:'reload'}))).then(()=>self.skipWaiting())));
self.addEventListener('activate',e=>e.waitUntil(caches.keys().then(k=>Promise.all(k.filter(x=>x!=C).map(x=>caches.delete(x)))).then(()=>self.clients.claim())));
self.addEventListener('fetch',e=>{if(e.request.mode!='navigate')return;const u=new URL(e.request.url);if(u.origin!=location.origin)return;
 e.respondWith((async()=>{const c=await caches.open(C);try{const r=await fetch(e.request,{cache:'no-cache'});if(r.ok)c.put('./',r.clone());return r}catch{return await c.match('./')||Response.error()}})())});
