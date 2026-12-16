<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>GitHub – Chuyên trang báo điện tử học đường</title>
<meta name="claude:search" content="Phiên bản thứ hai của trang báo điện tử học đường, phong cách neon tối. Có chữ gõ tự động, thanh tiến trình cuộn, ánh sáng bám theo chuột, thẻ lật và băng chuyền tin nổi bật. Giống trang tin dành cho giới trẻ.">
<style>
:root{--bg:#0d0b1e;--card:#171433;--ink:#f4f2ff;--mute:#a7a3cf;--p:#ff3cac;--c:#2de2e6;--y:#ffe14d;--line:#2b2755;box-sizing:border-box;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}
@media (prefers-color-scheme:light){:root:not([data-theme="dark"]){--bg:#f6f4ff;--card:#fff;--ink:#1a1638;--mute:#5f5a85;--line:#ddd8f5}}
:root[data-theme="light"]{--bg:#f6f4ff;--card:#fff;--ink:#1a1638;--mute:#5f5a85;--line:#ddd8f5}
html{scroll-behavior:smooth;scroll-padding-top:env(safe-area-inset-top,0px)}
*{box-sizing:border-box}
body{margin:0;background:var(--bg);color:var(--ink);font-family:"Be Vietnam Pro",system-ui,-apple-system,"Segoe UI",sans-serif;line-height:1.55;overflow-x:hidden}
a{color:inherit;text-decoration:none}
.wrap{max-width:1080px;margin:0 auto;padding:0 18px}
#bar{position:fixed;top:env(safe-area-inset-top,0px);left:0;height:4px;width:0;background:linear-gradient(90deg,var(--p),var(--c),var(--y));z-index:50}
#glow{position:fixed;width:340px;height:340px;border-radius:50%;pointer-events:none;background:radial-gradient(circle,rgba(255,60,172,.22),transparent 65%);transform:translate(-50%,-50%);left:50%;top:30%;z-index:0}
header{position:sticky;top:env(safe-area-inset-top,0px);z-index:20;background:color-mix(in srgb,var(--bg) 85%,transparent);backdrop-filter:blur(10px);border-bottom:1px solid var(--line)}
header .wrap{display:flex;justify-content:space-between;align-items:center;height:58px}
.logo{font-weight:800;letter-spacing:.5px;text-shadow:0 0 12px var(--p)}
.logo em{color:var(--c);font-style:normal}
nav{display:flex;gap:6px;align-items:center}
nav a{font-size:14px;font-weight:600;padding:6px 12px;border-radius:8px;position:relative}
nav a::after{content:"";position:absolute;left:12px;right:12px;bottom:2px;height:2px;background:var(--c);transform:scaleX(0);transition:.25s}
nav a:hover::after{transform:scaleX(1)}
#theme{border:1px solid var(--line);background:transparent;color:var(--ink);border-radius:8px;width:34px;height:34px;cursor:pointer}
.hero{position:relative;z-index:1;padding:80px 0 60px;text-align:center}
.hero h1{font-size:clamp(32px,7vw,64px);margin:0 0 12px;line-height:1.1}
.type{color:var(--c);text-shadow:0 0 18px var(--c);border-right:3px solid var(--p);padding-right:4px;animation:blink .8s step-end infinite}
.hero p{color:var(--mute);font-size:18px;max-width:520px;margin:0 auto 24px}
.btn{display:inline-block;padding:13px 26px;border-radius:12px;font-weight:700;color:#0d0b1e;background:linear-gradient(90deg,var(--p),var(--y));box-shadow:0 0 24px rgba(255,60,172,.5);transition:.25s}
.btn:hover{transform:scale(1.07) rotate(-1.5deg);box-shadow:0 0 38px rgba(255,60,172,.8)}
.spark{position:absolute;font-size:26px;animation:fl 6s ease-in-out infinite}
.spark:nth-child(1){left:8%;top:22%}.spark:nth-child(2){right:10%;top:16%;animation-delay:-2s}.spark:nth-child(3){left:18%;bottom:8%;animation-delay:-4s}.spark:nth-child(4){right:20%;bottom:12%;animation-delay:-1s}
section{position:relative;z-index:1}
h2{font-size:28px;margin:50px 0 16px}
h2 span{background:linear-gradient(90deg,var(--p),var(--c));-webkit-background-clip:text;background-clip:text;color:transparent}
.slider{display:flex;gap:16px;overflow-x:auto;scroll-snap-type:x mandatory;padding-bottom:12px}
.slide{flex:0 0 min(82%,420px);scroll-snap-align:start;border-radius:20px;padding:26px;min-height:200px;display:flex;flex-direction:column;justify-content:flex-end;color:#fff;position:relative;overflow:hidden;transition:.3s}
.slide:hover{transform:translateY(-6px)}
.slide b{font-size:44px;position:absolute;top:14px;right:18px}
.slide h3{margin:0 0 4px;font-size:20px}.slide small{opacity:.9}
.filters{display:flex;gap:8px;flex-wrap:wrap;margin:6px 0 18px}
.f{border:1px solid var(--line);background:var(--card);color:var(--ink);padding:7px 16px;border-radius:10px;font:600 14px inherit;cursor:pointer;transition:.2s}
.f:hover{border-color:var(--c)}
.f.on{background:var(--c);color:#0d0b1e;border-color:var(--c);box-shadow:0 0 16px var(--c)}
.grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(240px,1fr));gap:18px}
.flip{perspective:900px;height:210px;cursor:pointer}
.flip.hide{display:none}
.in{position:relative;width:100%;height:100%;transition:transform .6s;transform-style:preserve-3d}
.flip:hover .in,.flip.tap .in{transform:rotateY(180deg)}
.face{position:absolute;inset:0;backface-visibility:hidden;border-radius:18px;padding:20px;border:1px solid var(--line);background:var(--card);display:flex;flex-direction:column;justify-content:center}
.face.back{transform:rotateY(180deg);background:linear-gradient(135deg,var(--p),#7b4dff);color:#fff;border:0}
.face .e{font-size:40px}.face h3{margin:6px 0;font-size:17px;line-height:1.3}.face p{margin:0;font-size:14px;color:var(--mute)}
.face.back p{color:#fff}
.hint{color:var(--mute);font-size:13px;margin:0 0 10px}
.stats{display:grid;grid-template-columns:repeat(auto-fit,minmax(150px,1fr));gap:14px}
.st{background:var(--card);border:1px solid var(--line);border-radius:16px;padding:18px;text-align:center}
.st b{display:block;font-size:34px;color:var(--y);text-shadow:0 0 14px rgba(255,225,77,.6)}
.st small{color:var(--mute)}
.rv{opacity:0;transform:translateY(30px) scale(.97);transition:opacity .6s,transform .6s}
.rv.show{opacity:1;transform:none}
footer{margin-top:60px;border-top:1px solid var(--line);padding:28px 0;text-align:center;color:var(--mute);font-size:14px;position:relative;z-index:1}
@keyframes blink{50%{border-color:transparent}}
@keyframes fl{50%{transform:translateY(-20px) rotate(12deg)}}
@media (prefers-reduced-motion:reduce){*{animation:none!important;transition:none!important}.rv{opacity:1;transform:none}}
</style>
</head>
<body>
<div id="bar"></div><div id="glow"></div>
<header><div class="wrap"><a class="logo" href="#top">Git<em>Hub</em></a>
<nav><a href="#hot">Nổi bật</a><a href="#tin">Tin tức</a><a href="#so">Số liệu</a><button id="theme" aria-label="Đổi giao diện">☀️</button></nav></div></header>

<section class="hero" id="top"><i class="spark">⭐</i><i class="spark">🎧</i><i class="spark">📖</i><i class="spark">⚡</i>
<div class="wrap"><h1>Tin trường, <span class="type" id="ty"></span></h1>
<p>Chuyên trang báo điện tử học đường: nhanh, vui và đúng chất học sinh.</p>
<a class="btn" href="#hot">Khám phá ngay</a></div></section>

<main class="wrap">
<section id="hot"><h2><span>Nổi bật</span> tuần này</h2>
<div class="slider">
<div class="slide rv" style="background:linear-gradient(135deg,#ff3cac,#784ba0)"><b>🏆</b><h3>Hội thao toàn trường khai mạc</h3><small>Nội dung mẫu · Sự kiện</small></div>
<div class="slide rv" style="background:linear-gradient(135deg,#2de2e6,#3a6df0)"><b>🔬</b><h3>Ngày hội khoa học trẻ</h3><small>Nội dung mẫu · Học tập</small></div>
<div class="slide rv" style="background:linear-gradient(135deg,#ff9a3c,#ff3c6e)"><b>🎤</b><h3>Giai điệu tuổi học trò</h3><small>Nội dung mẫu · CLB</small></div>
</div></section>

<section id="tin"><h2><span>Tin</span> mới nhất</h2>
<p class="hint">Rê chuột (hoặc chạm) vào thẻ để lật xem tóm tắt.</p>
<div class="filters" id="fl"><button class="f on" data-f="all">Tất cả</button><button class="f" data-f="tt">Tin tức</button><button class="f" data-f="ht">Học tập</button><button class="f" data-f="sk">Sự kiện</button><button class="f" data-f="clb">CLB</button></div>
<div class="grid">
<div class="flip rv" data-c="tt"><div class="in"><div class="face"><span class="e">📰</span><h3>Thông báo lịch học kỳ mới</h3><p>Tin tức</p></div><div class="face back"><p>Tóm tắt mẫu: thay bằng nội dung thật của bài viết.</p></div></div></div>
<div class="flip rv" data-c="ht"><div class="in"><div class="face"><span class="e">📚</span><h3>Bí quyết ôn thi hiệu quả</h3><p>Học tập</p></div><div class="face back"><p>Tóm tắt mẫu: thay bằng nội dung thật của bài viết.</p></div></div></div>
<div class="flip rv" data-c="sk"><div class="in"><div class="face"><span class="e">🎉</span><h3>Đêm văn nghệ chào mừng</h3><p>Sự kiện</p></div><div class="face back"><p>Tóm tắt mẫu: thay bằng nội dung thật của bài viết.</p></div></div></div>
<div class="flip rv" data-c="clb"><div class="in"><div class="face"><span class="e">🎸</span><h3>CLB Âm nhạc tuyển thành viên</h3><p>CLB</p></div><div class="face back"><p>Tóm tắt mẫu: thay bằng nội dung thật của bài viết.</p></div></div></div>
<div class="flip rv" data-c="ht"><div class="in"><div class="face"><span class="e">🧪</span><h3>Dự án khoa học đáng chú ý</h3><p>Học tập</p></div><div class="face back"><p>Tóm tắt mẫu: thay bằng nội dung thật của bài viết.</p></div></div></div>
<div class="flip rv" data-c="sk"><div class="in"><div class="face"><span class="e">🌱</span><h3>Chiến dịch trồng cây xanh</h3><p>Sự kiện</p></div><div class="face back"><p>Tóm tắt mẫu: thay bằng nội dung thật của bài viết.</p></div></div></div>
</div></section>

<section id="so"><h2><span>Con số</span> ấn tượng</h2>
<div class="stats">
<div class="st rv"><b data-n="120">0</b><small>Bài viết</small></div>
<div class="st rv"><b data-n="35">0</b><small>Sự kiện</small></div>
<div class="st rv"><b data-n="18">0</b><small>Câu lạc bộ</small></div>
<div class="st rv"><b data-n="2400">0</b><small>Lượt đọc</small></div>
</div></section>
</main>
<footer>© GitHub · Chuyên trang báo điện tử học đường</footer>

<script>
const root=document.documentElement,tb=document.getElementById('theme');
tb.onclick=()=>{const dark=getComputedStyle(root).getPropertyValue('--bg').trim()==='#0d0b1e';root.dataset.theme=dark?'light':'dark';tb.textContent=dark?'🌙':'☀️'};
// typing
const words=['nóng hổi','vui nhộn','đáng đọc','của chúng mình'];let wi=0,ci=0,del=false;const ty=document.getElementById('ty');
(function t(){const w=words[wi];ty.textContent=w.slice(0,ci);
if(!del&&ci<w.length){ci++;setTimeout(t,110)}else if(!del){del=true;setTimeout(t,1300)}
else if(ci>0){ci--;setTimeout(t,55)}else{del=false;wi=(wi+1)%words.length;setTimeout(t,300)}})();
// scroll bar + glow
addEventListener('scroll',()=>{const h=document.documentElement;document.getElementById('bar').style.width=(h.scrollTop/(h.scrollHeight-h.clientHeight||1)*100)+'%'});
const g=document.getElementById('glow');
addEventListener('pointermove',e=>{g.style.left=e.clientX+'px';g.style.top=e.clientY+'px'});
// filter + tap flip
document.getElementById('fl').onclick=e=>{const b=e.target.closest('.f');if(!b)return;
document.querySelectorAll('.f').forEach(x=>x.classList.toggle('on',x===b));
document.querySelectorAll('.flip').forEach(p=>p.classList.toggle('hide',b.dataset.f!=='all'&&p.dataset.c!==b.dataset.f))};
document.querySelectorAll('.flip').forEach(f=>f.onclick=()=>f.classList.toggle('tap'));
// reveal + counters
const io=new IntersectionObserver(es=>es.forEach(e=>{if(!e.isIntersecting)return;e.target.classList.add('show');
const n=e.target.querySelector('[data-n]');if(n){const to=+n.dataset.n;let s=null;
const step=ts=>{s=s||ts;const p=Math.min((ts-s)/1300,1);n.textContent=Math.round(to*p).toLocaleString('vi-VN');if(p<1)requestAnimationFrame(step)};requestAnimationFrame(step)}
io.unobserve(e.target)}),{threshold:.15});
document.querySelectorAll('.rv').forEach(el=>io.observe(el));
</script>
</body>
</html>
