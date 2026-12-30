/* Keeps a copy of the page on the phone, so it opens without internet.
   Put this file next to index.html. */
const C='board-games-2';
const fresh=()=>fetch('./',{cache:'no-cache'}).then(r=>r.ok?caches.open(C).then(c=>c.put('./',r)):null);
self.addEventListener('install',e=>e.waitUntil(caches.open(C).then(c=>c.add('./')).then(()=>self.skipWaiting())));
self.addEventListener('activate',e=>e.waitUntil(caches.keys().then(k=>Promise.all(k.filter(x=>x.startsWith('board-games-')&&x!=C).map(x=>caches.delete(x)))).then(()=>self.clients.claim())));
/* the saved copy opens at once; a newer one is fetched quietly for next time */
self.addEventListener('fetch',e=>{if(e.request.mode!='navigate')return;const p=new URL(e.request.url).pathname,s=new URL(self.registration.scope).pathname;if(p!=s&&p!=s+'index.html')return;e.waitUntil(fresh().catch(()=>{}));e.respondWith(caches.match('./',{cacheName:C}).then(r=>r||fetch(e.request)))});
