<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8" />
<meta name="viewport" content="width=device-width,initial-scale=1" />
<title>NexusShop — Everyday Essentials, Thoughtfully Made</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Fraunces:wght@500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" crossorigin="anonymous">

<style>
/* ========== TOKENS ========== */
:root{
  --bg:#f7f3ec;
  --surface:#fffdf8;
  --surface-2:#f0eae1;
  --ink:#1f2a24;
  --ink-2:#5a655e;
  --ink-3:#8a948d;
  --primary:#1f4d3a;
  --primary-soft:#e3efe8;
  --accent:#d9774a;
  --accent-soft:#fbebe2;
  --line:#e5ddd2;

  --radius-lg:28px;
  --radius-md:18px;
  --radius-sm:12px;
  --radius-pill:999px;

  --shadow-sm:0 2px 6px rgba(31,42,36,.06);
  --shadow-md:0 14px 34px -16px rgba(31,42,36,.22);
  --shadow-lg:0 22px 50px -18px rgba(31,42,36,.28);

  --maxw:1240px;
}

/* ========== BASE ========== */
*,*::before,*::after{box-sizing:border-box}
html{scroll-behavior:smooth}
body{
  margin:0;
  font-family:'DM Sans',system-ui,-apple-system,'Segoe UI',sans-serif;
  font-size:16px;
  line-height:1.55;
  color:var(--ink);
  background:var(--bg);
  -webkit-font-smoothing:antialiased;
}
h1,h2,h3,h4{margin:0;line-height:1.15;letter-spacing:-.02em}
h1,h2,h3{font-family:'Fraunces',Georgia,serif;font-weight:600}
p{margin:0}
img{max-width:100%;display:block}
a{color:inherit;text-decoration:none}
button{font:inherit;color:inherit;cursor:pointer;border:0;background:none}
ul{margin:0;padding:0;list-style:none}
[hidden]{display:none!important}

:focus-visible{
  outline:2px solid var(--accent);
  outline-offset:3px;
  border-radius:4px;
}

.wrap{width:100%;max-width:var(--maxw);margin-inline:auto;padding-inline:24px}

/* ========== TOP NOTE ========== */
.top-note{
  background:var(--primary);
  color:#f4f1ea;
  font-size:.8125rem;
  letter-spacing:.01em;
  text-align:center;
  padding:9px 16px;
}
.top-note i{color:#f0b27a;margin-right:6px}

/* ========== HEADER ========== */
.site-header{
  position:sticky;
  top:0;
  z-index:60;
  background:rgba(247,243,236,.9);
  backdrop-filter:blur(16px);
  -webkit-backdrop-filter:blur(16px);
  border-bottom:1px solid var(--line);
}
.header-inner{
  display:flex;
  align-items:center;
  flex-wrap:wrap;
  gap:14px 22px;
  min-height:76px;
  padding-block:14px;
}

.logo{
  display:inline-flex;
  align-items:center;
  gap:10px;
  font-family:'Fraunces',Georgia,serif;
  font-size:1.25rem;
  font-weight:600;
  letter-spacing:-.02em;
  flex-shrink:0;
}
.logo-mark{
  display:grid;
  place-items:center;
  width:38px;height:38px;
  border-radius:50%;
  background:var(--primary);
  color:#fffaf0;
  font-family:'Fraunces',serif;
  font-size:1rem;
  font-weight:700;
}

/* Header search */
.header-search{
  position:relative;
  flex:1 1 260px;
  max-width:420px;
}
.header-search i{
  position:absolute;
  left:15px;top:50%;
  transform:translateY(-50%);
  color:var(--ink-3);
  font-size:.9rem;
  pointer-events:none;
}
.header-search input{
  width:100%;
  padding:11px 16px 11px 42px;
  font-size:.9375rem;
  color:var(--ink);
  background:var(--surface);
  border:1px solid var(--line);
  border-radius:var(--radius-pill);
  transition:border-color .16s, box-shadow .16s;
}
.header-search input::placeholder{color:var(--ink-3)}
.header-search input:focus{
  outline:none;
  border-color:var(--primary);
  box-shadow:0 0 0 4px rgba(31,77,58,.08);
}

/* Nav */
.nav{display:flex;align-items:center;gap:24px;margin-left:auto}
.nav a{
  font-size:.9375rem;
  font-weight:500;
  color:var(--ink-2);
  transition:color .15s;
  white-space:nowrap;
}
.nav a:hover,.nav a.is-active{color:var(--primary)}
.nav a.is-active{font-weight:700}

/* Actions */
.actions{display:flex;align-items:center;gap:4px}
.icon-btn{
  position:relative;
  display:grid;
  place-items:center;
  width:42px;height:42px;
  border-radius:50%;
  color:var(--ink);
  font-size:1.0625rem;
  transition:background .15s, transform .12s;
}
.icon-btn:hover{background:var(--surface-2)}
.icon-btn:active{transform:scale(.94)}
.badge{
  position:absolute;
  top:4px;right:3px;
  min-width:18px;height:18px;
  padding:0 5px;
  display:grid;place-items:center;
  font-size:.6875rem;
  font-weight:700;
  color:#fff;
  background:var(--accent);
  border-radius:var(--radius-pill);
  transition:transform .2s;
}
.badge.pop{transform:scale(1.35)}

/* ========== HERO ========== */
.hero{padding-block:clamp(32px,5vw,56px)}
.hero-card{
  position:relative;
  display:grid;
  grid-template-columns:1.05fr .95fr;
  gap:clamp(28px,4vw,56px);
  align-items:center;
  padding:clamp(28px,4.5vw,56px);
  background:var(--surface);
  border:1px solid var(--line);
  border-radius:var(--radius-lg);
  overflow:hidden;
  box-shadow:var(--shadow-sm);
}
.hero-card::before{
  content:"";
  position:absolute;
  right:-10%;
  top:-30%;
  width:55%;
  aspect-ratio:1;
  border-radius:50%;
  background:radial-gradient(circle,rgba(217,119,74,.12),transparent 70%);
  pointer-events:none;
}
.hero-card::after{
  content:"";
  position:absolute;
  left:-15%;
  bottom:-40%;
  width:50%;
  aspect-ratio:1;
  border-radius:50%;
  background:radial-gradient(circle,rgba(31,77,58,.10),transparent 70%);
  pointer-events:none;
}
.hero-copy{position:relative;z-index:1}
.eyebrow{
  display:inline-flex;
  align-items:center;
  gap:8px;
  padding:6px 14px;
  font-size:.75rem;
  font-weight:700;
  letter-spacing:.09em;
  text-transform:uppercase;
  color:var(--primary);
  background:var(--primary-soft);
  border-radius:var(--radius-pill);
  margin-bottom:20px;
}
.hero h1{
  font-size:clamp(2.125rem,4.4vw,3.5rem);
  line-height:1.06;
  letter-spacing:-.03em;
  margin-bottom:18px;
}
.hero h1 em{
  font-style:normal;
  color:var(--accent);
}
.hero-copy > p{
  font-size:1.0625rem;
  color:var(--ink-2);
  max-width:48ch;
  margin-bottom:26px;
}

/* Hero search */
.hero-search{
  display:flex;
  gap:8px;
  max-width:500px;
  margin-bottom:30px;
  padding:5px;
  background:var(--bg);
  border:1px solid var(--line);
  border-radius:var(--radius-pill);
}
.hero-search i{
  align-self:center;
  margin-left:14px;
  color:var(--ink-3);
  font-size:.9rem;
}
.hero-search input{
  flex:1;
  min-width:0;
  padding:10px 8px;
  font-size:.9375rem;
  color:var(--ink);
  background:transparent;
  border:0;
}
.hero-search input:focus{outline:none}
.hero-search button{
  padding:11px 22px;
  font-size:.875rem;
  font-weight:600;
  color:#fff;
  background:var(--primary);
  border-radius:var(--radius-pill);
  transition:background .16s, transform .12s;
  white-space:nowrap;
}
.hero-search button:hover{background:#173c2d}
.hero-search button:active{transform:scale(.98)}

.hero-stats{display:flex;flex-wrap:wrap;gap:34px}
.stat strong{
  display:block;
  font-family:'Fraunces',serif;
  font-size:1.5rem;
  font-weight:600;
  letter-spacing:-.02em;
}
.stat span{font-size:.8125rem;color:var(--ink-2)}

/* Hero visual */
.hero-visual{
  position:relative;
  z-index:1;
  display:grid;
  place-items:center;
}
.visual-main{
  position:relative;
  width:100%;
  max-width:380px;
  aspect-ratio:1/1.02;
  display:flex;
  flex-direction:column;
  justify-content:space-between;
  padding:24px;
  border-radius:24px;
  background:linear-gradient(150deg,#1f4d3a 0%,#2b6a50 58%,#3c8465 100%);
  color:#f7f3ec;
  box-shadow:var(--shadow-lg);
}
.visual-main .vm-icon{
  display:grid;
  place-items:center;
  width:64px;height:64px;
  border-radius:18px;
  background:rgba(255,255,255,.14);
  font-size:1.75rem;
}
.visual-main h3{
  font-size:1.375rem;
  letter-spacing:-.02em;
  line-height:1.2;
  margin-top:auto;
  margin-bottom:4px;
}
.visual-main p{
  font-size:.8125rem;
  color:rgba(247,243,236,.7);
}
.visual-main .vm-link{
  display:inline-flex;
  align-items:center;
  gap:7px;
  margin-top:14px;
  font-size:.8125rem;
  font-weight:600;
  color:#f0b27a;
}
.mini-card{
  position:absolute;
  display:flex;
  align-items:center;
  gap:10px;
  padding:11px 14px;
  background:var(--surface);
  border:1px solid var(--line);
  border-radius:14px;
  box-shadow:var(--shadow-md);
  font-size:.8125rem;
  font-weight:600;
  line-height:1.3;
  white-space:nowrap;
}
.mini-card small{
  display:block;
  font-size:.6875rem;
  font-weight:500;
  color:var(--ink-2);
}
.mini-card .mi{
  display:grid;
  place-items:center;
  width:32px;height:32px;
  border-radius:9px;
  background:var(--accent-soft);
  color:var(--accent);
  font-size:.8125rem;
  flex-shrink:0;
}
.mini-rating{top:16px;left:-16px}
.mini-ship{bottom:18px;right:-14px}

/* ========== CATEGORY TILES ========== */
.cats{padding-block:clamp(28px,4vw,44px)}
.cat-grid{
  display:grid;
  grid-template-columns:repeat(5,1fr);
  gap:12px;
}
.cat-card{
  display:flex;
  align-items:center;
  gap:12px;
  padding:16px;
  text-align:left;
  background:var(--surface);
  border:1px solid var(--line);
  border-radius:var(--radius-md);
  transition:transform .16s, border-color .16s, box-shadow .16s;
}
.cat-card:hover{
  transform:translateY(-2px);
  border-color:var(--primary);
  box-shadow:var(--shadow-sm);
}
.cat-icon{
  display:grid;
  place-items:center;
  width:40px;height:40px;
  border-radius:12px;
  background:var(--primary-soft);
  color:var(--primary);
  font-size:.9375rem;
  flex-shrink:0;
}
.cat-card strong{
  display:block;
  font-size:.875rem;
  font-weight:600;
  line-height:1.2;
}
.cat-card span{
  display:block;
  font-size:.75rem;
  color:var(--ink-2);
}

/* ========== SHOP LAYOUT ========== */
.shop{padding-block:clamp(28px,4vw,44px) clamp(44px,6vw,72px)}
.shop-layout{
  display:grid;
  grid-template-columns:236px 1fr;
  gap:clamp(22px,3vw,36px);
  align-items:start;
}

/* Sidebar filters */
.filters{
  position:sticky;
  top:96px;
  padding:20px;
  background:var(--surface);
  border:1px solid var(--line);
  border-radius:var(--radius-md);
}
.filter-group + .filter-group{
  margin-top:22px;
  padding-top:20px;
  border-top:1px solid var(--line);
}
.filter-group h3{
  font-family:'DM Sans',sans-serif;
  font-size:.6875rem;
  font-weight:700;
  letter-spacing:.1em;
  text-transform:uppercase;
  color:var(--ink-3);
  margin-bottom:10px;
}
.radio-list{display:flex;flex-direction:column;gap:4px}
.radio-list label{
  display:flex;
  align-items:center;
  gap:10px;
  padding:9px 10px;
  font-size:.875rem;
  font-weight:500;
  color:var(--ink-2);
  border-radius:9px;
  cursor:pointer;
  transition:background .14s, color .14s;
}
.radio-list label:hover{background:var(--bg);color:var(--ink)}
.radio-list input{
  width:16px;height:16px;
  accent-color:var(--primary);
  flex-shrink:0;
}
.radio-list .count{
  margin-left:auto;
  font-size:.75rem;
  color:var(--ink-3);
}
.sort-select{
  width:100%;
  padding:10px 12px;
  font-size:.875rem;
  color:var(--ink);
  background:var(--bg);
  border:1px solid var(--line);
  border-radius:9px;
}
.clear-btn{
  display:inline-flex;
  align-items:center;
  gap:7px;
  margin-top:18px;
  font-size:.8125rem;
  font-weight:600;
  color:var(--accent);
}
.clear-btn:hover{text-decoration:underline}

/* Product grid */
.shop-main{min-width:0}
.shop-top{
  display:flex;
  flex-wrap:wrap;
  align-items:center;
  justify-content:space-between;
  gap:12px;
  margin-bottom:18px;
}
.shop-top h2{
  font-size:clamp(1.5rem,2.6vw,1.875rem);
}
.shop-top p{
  font-size:.875rem;
  color:var(--ink-2);
  margin-top:3px;
}
.product-grid{
  display:grid;
  grid-template-columns:repeat(auto-fill,minmax(220px,1fr));
  gap:18px;
}

.product-card{
  display:flex;
  flex-direction:column;
  background:var(--surface);
  border:1px solid var(--line);
  border-radius:var(--radius-md);
  overflow:hidden;
  transition:transform .2s, box-shadow .2s, border-color .2s;
}
.product-card:hover{
  transform:translateY(-3px);
  border-color:transparent;
  box-shadow:var(--shadow-md);
}

.product-media{
  position:relative;
  aspect-ratio:4/3;
  display:grid;
  place-items:center;
  background:linear-gradient(145deg,var(--g1,#f0eae1),var(--g2,#e5ddd2));
}
.product-media > i{
  font-size:2.5rem;
  color:var(--ic,var(--ink-2));
  opacity:.9;
  transition:transform .25s ease;
}
.product-card:hover .product-media > i{transform:scale(1.08)}

.product-badge{
  position:absolute;
  top:10px;left:10px;
  padding:4px 10px;
  font-size:.6875rem;
  font-weight:700;
  letter-spacing:.05em;
  text-transform:uppercase;
  border-radius:var(--radius-pill);
  background:var(--primary);
  color:#fff;
}
.product-badge.sale{background:var(--accent)}

.wish-btn{
  position:absolute;
  top:9px;right:9px;
  width:32px;height:32px;
  display:grid;place-items:center;
  border-radius:50%;
  background:rgba(255,253,248,.92);
  color:var(--ink-2);
  font-size:.75rem;
  box-shadow:var(--shadow-sm);
  transition:color .15s, transform .15s;
}
.wish-btn:hover{color:#c94f4f;transform:scale(1.08)}
.wish-btn.is-on{color:#c94f4f}

.product-body{
  display:flex;
  flex-direction:column;
  flex:1;
  gap:8px;
  padding:14px 14px 16px;
}
.product-cat{
  font-size:.6875rem;
  font-weight:700;
  letter-spacing:.08em;
  text-transform:uppercase;
  color:var(--ink-3);
}
.product-title{
  font-family:'DM Sans',sans-serif;
  font-size:.9375rem;
  font-weight:600;
  line-height:1.3;
  letter-spacing:-.005em;
}
.product-rating{
  display:flex;
  align-items:center;
  gap:6px;
  font-size:.75rem;
  color:var(--ink-2);
}
.stars{color:var(--accent);font-size:.6875rem;letter-spacing:1px}

.product-bottom{
  display:flex;
  align-items:center;
  justify-content:space-between;
  gap:8px;
  margin-top:auto;
  padding-top:6px;
}
.price .now{
  font-size:1.0625rem;
  font-weight:700;
  letter-spacing:-.02em;
}
.price .was{
  margin-left:6px;
  font-size:.8125rem;
  color:var(--ink-3);
  text-decoration:line-through;
}
.add-btn{
  display:inline-flex;
  align-items:center;
  gap:6px;
  padding:9px 14px;
  font-size:.8125rem;
  font-weight:600;
  color:#fff;
  background:var(--primary);
  border-radius:var(--radius-pill);
  transition:background .16s, transform .12s;
  white-space:nowrap;
}
.add-btn:hover{background:#173c2d}
.add-btn:active{transform:scale(.97)}

.empty-state{
  grid-column:1/-1;
  padding:48px 20px;
  text-align:center;
  color:var(--ink-2);
  background:var(--surface);
  border:1px dashed var(--line);
  border-radius:var(--radius-md);
}
.empty-state i{
  display:block;
  font-size:1.625rem;
  color:var(--ink-3);
  margin-bottom:10px;
}

/* ========== FEATURE BAND ========== */
.features{padding-block:clamp(20px,3vw,32px)}
.feature-band{
  display:grid;
  grid-template-columns:repeat(4,1fr);
  gap:20px;
  padding:clamp(24px,3.5vw,38px);
  background:var(--primary);
  border-radius:var(--radius-lg);
  color:#f4f1ea;
}
.feature-item{display:flex;align-items:center;gap:13px}
.feature-item i{
  display:grid;
  place-items:center;
  width:42px;height:42px;
  border-radius:12px;
  background:rgba(255,255,255,.12);
  color:#f0b27a;
  font-size:1rem;
  flex-shrink:0;
}
.feature-item strong{
  display:block;
  font-size:.875rem;
  font-weight:600;
}
.feature-item span{
  display:block;
  font-size:.75rem;
  color:rgba(244,241,234,.65);
}

/* ========== NEWSLETTER ========== */
.newsletter{padding-block:clamp(32px,5vw,56px)}
.nl-card{
  display:flex;
  flex-wrap:wrap;
  align-items:center;
  justify-content:space-between;
  gap:24px;
  padding:clamp(26px,4vw,40px);
  background:var(--surface);
  border:1px solid var(--line);
  border-radius:var(--radius-lg);
}
.nl-card h2{
  font-size:clamp(1.375rem,2.5vw,1.875rem);
  margin-bottom:6px;
}
.nl-card p{
  font-size:.9375rem;
  color:var(--ink-2);
  max-width:46ch;
}
.nl-form{display:flex;gap:8px;flex-wrap:wrap}
.nl-form input{
  padding:12px 18px;
  width:min(280px,100%);
  font-size:.9375rem;
  color:var(--ink);
  background:var(--bg);
  border:1px solid var(--line);
  border-radius:var(--radius-pill);
}
.nl-form input::placeholder{color:var(--ink-3)}
.nl-form input:focus{
  outline:none;
  border-color:var(--primary);
  box-shadow:0 0 0 4px rgba(31,77,58,.08);
}
.nl-form button{
  padding:12px 24px;
  font-size:.875rem;
  font-weight:600;
  color:#fff;
  background:var(--primary);
  border-radius:var(--radius-pill);
  transition:background .16s;
}
.nl-form button:hover{background:#173c2d}

/* ========== FOOTER ========== */
.site-footer{
  border-top:1px solid var(--line);
  background:var(--surface);
  padding-block:44px 28px;
}
.footer-grid{
  display:grid;
  grid-template-columns:1.6fr repeat(3,1fr);
  gap:32px;
  margin-bottom:34px;
}
.footer-brand p{
  font-size:.875rem;
  color:var(--ink-2);
  max-width:32ch;
  margin:12px 0 16px;
}
.socials{display:flex;gap:8px}
.socials a{
  display:grid;place-items:center;
  width:34px;height:34px;
  border-radius:50%;
  background:var(--surface-2);
  color:var(--ink-2);
  font-size:.8125rem;
  transition:background .15s, color .15s;
}
.socials a:hover{background:var(--primary);color:#fff}

.footer-col h4{
  font-family:'DM Sans',sans-serif;
  font-size:.6875rem;
  font-weight:700;
  letter-spacing:.1em;
  text-transform:uppercase;
  color:var(--ink);
  margin-bottom:14px;
}
.footer-col li{margin-bottom:9px}
.footer-col a{font-size:.875rem;color:var(--ink-2);transition:color .15s}
.footer-col a:hover{color:var(--primary)}

.footer-bottom{
  display:flex;
  flex-wrap:wrap;
  justify-content:space-between;
  gap:10px;
  padding-top:22px;
  border-top:1px solid var(--line);
  font-size:.8125rem;
  color:var(--ink-3);
}

/* ========== TOAST ========== */
.toast{
  position:fixed;
  left:50%;
  bottom:24px;
  z-index:120;
  display:flex;
  align-items:center;
  gap:10px;
  padding:12px 20px;
  font-size:.875rem;
  font-weight:500;
  color:#fff;
  background:var(--ink);
  border-radius:var(--radius-pill);
  box-shadow:var(--shadow-lg);
  transform:translate(-50%,140%);
  opacity:0;
  transition:transform .32s cubic-bezier(.2,.9,.3,1.2), opacity .25s;
  pointer-events:none;
}
.toast.show{transform:translate(-50%,0);opacity:1}
.toast i{color:#7dda9a}

/* ========== RESPONSIVE ========== */
@media (max-width:1040px){
  .hero-card{grid-template-columns:1fr}
  .hero-visual{order:-1;max-width:480px;margin-inline:auto}
  .cat-grid{grid-template-columns:repeat(3,1fr)}
  .shop-layout{grid-template-columns:1fr}
  .filters{position:static}
  .feature-band{grid-template-columns:repeat(2,1fr)}
  .footer-grid{grid-template-columns:1fr 1fr}
}

@media (max-width:760px){
  .wrap{padding-inline:18px}
  .nav{display:none}
  .header-search{order:3;flex-basis:100%;max-width:none}
  .mini-rating{left:6px;top:10px}
  .mini-ship{right:4px;bottom:12px}
}

@media (max-width:600px){
  .hero-stats{gap:22px}
  .cat-grid{grid-template-columns:repeat(2,1fr)}
  .product-grid{grid-template-columns:repeat(2,1fr);gap:12px}
  .product-body{padding:11px}
  .add-btn{padding:8px 11px;font-size:.75rem}
  .feature-band{grid-template-columns:1fr}
  .nl-card{flex-direction:column;align-items:flex-start}
  .footer-grid{grid-template-columns:1fr}
}

@media (max-width:400px){
  .product-grid{grid-template-columns:1fr}
}

@media (prefers-reduced-motion:reduce){
  *{animation:none!important;transition:none!important;scroll-behavior:auto!important}
}
</style>
</head>
<body>

<!-- ===== Top note ===== -->
<div class="top-note">
  <i class="fa-solid fa-truck-fast"></i> Free express shipping on orders over $75
</div>

<!-- ===== Header ===== -->
<header class="site-header">
  <div class="wrap header-inner">

    <a href="#" class="logo" aria-label="NexusShop home">
      <span class="logo-mark" aria-hidden="true">N</span>
      NexusShop
    </a>

    <div class="header-search">
      <i class="fa-solid fa-magnifying-glass" aria-hidden="true"></i>
      <input type="search" id="headerSearch" placeholder="Search products…" aria-label="Search products">
    </div>

    <nav class="nav" aria-label="Main navigation">
      <a href="#shop" class="is-active">Shop</a>
      <a href="#">Collections</a>
      <a href="#">Journal</a>
      <a href="#">Support</a>
    </nav>

    <div class="actions">
      <button class="icon-btn" aria-label="Account"><i class="fa-regular fa-user"></i></button>
      <button class="icon-btn" aria-label="Wishlist"><i class="fa-regular fa-heart"></i></button>
      <button class="icon-btn" aria-label="Shopping cart">
        <i class="fa-solid fa-bag-shopping"></i>
        <span class="badge" id="cartCount">0</span>
      </button>
    </div>

  </div>
</header>

<main>

  <!-- ===== Hero ===== -->
  <section class="hero">
    <div class="wrap">
      <div class="hero-card">

        <div class="hero-copy">
          <span class="eyebrow"><i class="fa-solid fa-leaf"></i> Thoughtfully curated</span>
          <h1>Good design for <em>everyday</em> living.</h1>
          <p>
            A small, carefully chosen collection of tech and lifestyle pieces.
            Honest pricing, real reviews, and free delivery in 48 hours.
          </p>

          <form class="hero-search" id="heroSearchForm">
            <i class="fa-solid fa-magnifying-glass" aria-hidden="true"></i>
            <input type="search" id="heroSearch" placeholder="What are you looking for?" aria-label="Search products from hero">
            <button type="submit">Search</button>
          </form>

          <div class="hero-stats">
            <div class="stat"><strong>12k+</strong><span>Happy customers</span></div>
            <div class="stat"><strong>4.9/5</strong><span>Average rating</span></div>
            <div class="stat"><strong>48h</strong><span>Free delivery</span></div>
          </div>
        </div>

        <div class="hero-visual">
          <div class="visual-main">
            <span class="vm-icon"><i class="fa-solid fa-headphones-simple"></i></span>
            <div>
              <h3>New season audio</h3>
              <p>Wireless headphones, speakers and more.</p>
              <a href="#shop" class="vm-link">Explore audio <i class="fa-solid fa-arrow-right"></i></a>
            </div>
          </div>

          <div class="mini-card mini-rating">
            <span class="mi"><i class="fa-solid fa-star"></i></span>
            <span>4.9 / 5.0<small>2,481 reviews</small></span>
          </div>

          <div class="mini-card mini-ship">
            <span class="mi"><i class="fa-solid fa-box-open"></i></span>
            <span>Free shipping<small>Orders over $75</small></span>
          </div>
        </div>

      </div>
    </div>
  </section>

  <!-- ===== Category tiles ===== -->
  <section class="cats">
    <div class="wrap cat-grid">
      <button class="cat-card" data-category="audio">
        <span class="cat-icon"><i class="fa-solid fa-headphones"></i></span>
        <span><strong>Audio</strong><span>2 products</span></span>
      </button>
      <button class="cat-card" data-category="wearables">
        <span class="cat-icon"><i class="fa-solid fa-stopwatch"></i></span>
        <span><strong>Wearables</strong><span>1 product</span></span>
      </button>
      <button class="cat-card" data-category="desk">
        <span class="cat-icon"><i class="fa-solid fa-keyboard"></i></span>
        <span><strong>Desk setup</strong><span>3 products</span></span>
      </button>
      <button class="cat-card" data-category="lifestyle">
        <span class="cat-icon"><i class="fa-solid fa-shoe-prints"></i></span>
        <span><strong>Lifestyle</strong><span>2 products</span></span>
      </button>
      <button class="cat-card" data-category="all">
        <span class="cat-icon"><i class="fa-solid fa-layer-group"></i></span>
        <span><strong>All products</strong><span>8 products</span></span>
      </button>
    </div>
  </section>

  <!-- ===== Shop ===== -->
  <section class="shop" id="shop">
    <div class="wrap shop-layout">

      <!-- Filters -->
      <aside class="filters" aria-label="Product filters">
        <div class="filter-group">
          <h3>Category</h3>
          <div class="radio-list">
            <label><input type="radio" name="category" value="all" checked> All products <span class="count">8</span></label>
            <label><input type="radio" name="category" value="audio"> Audio <span class="count">2</span></label>
            <label><input type="radio" name="category" value="wearables"> Wearables <span class="count">1</span></label>
            <label><input type="radio" name="category" value="desk"> Desk setup <span class="count">3</span></label>
            <label><input type="radio" name="category" value="lifestyle"> Lifestyle <span class="count">2</span></label>
          </div>
        </div>

        <div class="filter-group">
          <h3>Sort by</h3>
          <select class="sort-select" id="sortSelect" aria-label="Sort products">
            <option value="featured">Featured</option>
            <option value="price-low">Price: low to high</option>
            <option value="price-high">Price: high to low</option>
          </select>
        </div>

        <button class="clear-btn" id="clearFilters">
          <i class="fa-solid fa-rotate-left"></i> Clear all filters
        </button>
      </aside>

      <!-- Products -->
      <div class="shop-main">
        <div class="shop-top">
          <div>
            <h2>Featured products</h2>
            <p>Small-batch favourites, ready to ship.</p>
          </div>
        </div>

        <div class="product-grid" id="productGrid">

          <!-- 1 -->
          <article class="product-card" data-category="audio" data-price="189" data-title="Aura Wireless Headphones">
            <div class="product-media" style="--g1:#eef2ff;--g2:#dbe4ff;--ic:#4c6ef5">
              <span class="product-badge sale">Sale</span>
              <button class="wish-btn" aria-label="Add Aura Wireless Headphones to wishlist"><i class="fa-regular fa-heart"></i></button>
              <i class="fa-solid fa-headphones"></i>
            </div>
            <div class="product-body">
              <span class="product-cat">Audio</span>
              <h3 class="product-title">Aura Wireless Headphones</h3>
              <div class="product-rating"><span class="stars">★★★★★</span> 4.9 (312)</div>
              <div class="product-bottom">
                <div class="price"><span class="now">$189</span><span class="was">$249</span></div>
                <button class="add-btn" data-name="Aura Wireless Headphones"><i class="fa-solid fa-plus"></i> Add</button>
              </div>
            </div>
          </article>

          <!-- 2 -->
          <article class="product-card" data-category="wearables" data-price="249" data-title="Lumen Smart Watch">
            <div class="product-media" style="--g1:#fff4e6;--g2:#ffe8cc;--ic:#f08c00">
              <span class="product-badge">New</span>
              <button class="wish-btn" aria-label="Add Lumen Smart Watch to wishlist"><i class="fa-regular fa-heart"></i></button>
              <i class="fa-solid fa-stopwatch"></i>
            </div>
            <div class="product-body">
              <span class="product-cat">Wearables</span>
              <h3 class="product-title">Lumen Smart Watch</h3>
              <div class="product-rating"><span class="stars">★★★★★</span> 4.8 (204)</div>
              <div class="product-bottom">
                <div class="price"><span class="now">$249</span></div>
                <button class="add-btn" data-name="Lumen Smart Watch"><i class="fa-solid fa-plus"></i> Add</button>
              </div>
            </div>
          </article>

          <!-- 3 -->
          <article class="product-card" data-category="desk" data-price="129" data-title="Nimbus Mechanical Keyboard">
            <div class="product-media" style="--g1:#e6fcf5;--g2:#c3fae8;--ic:#0ca678">
              <button class="wish-btn" aria-label="Add Nimbus Mechanical Keyboard to wishlist"><i class="fa-regular fa-heart"></i></button>
              <i class="fa-solid fa-keyboard"></i>
            </div>
            <div class="product-body">
              <span class="product-cat">Desk setup</span>
              <h3 class="product-title">Nimbus Mechanical Keyboard</h3>
              <div class="product-rating"><span class="stars">★★★★☆</span> 4.6 (158)</div>
              <div class="product-bottom">
                <div class="price"><span class="now">$129</span></div>
                <button class="add-btn" data-name="Nimbus Mechanical Keyboard"><i class="fa-solid fa-plus"></i> Add</button>
              </div>
            </div>
          </article>

          <!-- 4 -->
          <article class="product-card" data-category="desk" data-price="79" data-title="Halo Adjustable Desk Lamp">
            <div class="product-media" style="--g1:#fff9db;--g2:#fff3bf;--ic:#f59f00">
              <button class="wish-btn" aria-label="Add Halo Adjustable Desk Lamp to wishlist"><i class="fa-regular fa-heart"></i></button>
              <i class="fa-solid fa-lightbulb"></i>
            </div>
            <div class="product-body">
              <span class="product-cat">Desk setup</span>
              <h3 class="product-title">Halo Adjustable Desk Lamp</h3>
              <div class="product-rating"><span class="stars">★★★★★</span> 4.7 (96)</div>
              <div class="product-bottom">
                <div class="price"><span class="now">$79</span><span class="was">$95</span></div>
                <button class="add-btn" data-name="Halo Adjustable Desk Lamp"><i class="fa-solid fa-plus"></i> Add</button>
              </div>
            </div>
          </article>

          <!-- 5 -->
          <article class="product-card" data-category="audio" data-price="99" data-title="Pulse Bluetooth Speaker">
            <div class="product-media" style="--g1:#f3f0ff;--g2:#e5dbff;--ic:#7048e8">
              <span class="product-badge sale">−20%</span>
              <button class="wish-btn" aria-label="Add Pulse Bluetooth Speaker to wishlist"><i class="fa-regular fa-heart"></i></button>
              <i class="fa-solid fa-volume-high"></i>
            </div>
            <div class="product-body">
              <span class="product-cat">Audio</span>
              <h3 class="product-title">Pulse Bluetooth Speaker</h3>
              <div class="product-rating"><span class="stars">★★★★☆</span> 4.5 (141)</div>
              <div class="product-bottom">
                <div class="price"><span class="now">$99</span><span class="was">$124</span></div>
                <button class="add-btn" data-name="Pulse Bluetooth Speaker"><i class="fa-solid fa-plus"></i> Add</button>
              </div>
            </div>
          </article>

          <!-- 6 -->
          <article class="product-card" data-category="lifestyle" data-price="139" data-title="Vertex Running Shoes">
            <div class="product-media" style="--g1:#ffe3e3;--g2:#ffc9c9;--ic:#e03131">
              <button class="wish-btn" aria-label="Add Vertex Running Shoes to wishlist"><i class="fa-regular fa-heart"></i></button>
              <i class="fa-solid fa-shoe-prints"></i>
            </div>
            <div class="product-body">
              <span class="product-cat">Lifestyle</span>
              <h3 class="product-title">Vertex Running Shoes</h3>
              <div class="product-rating"><span class="stars">★★★★★</span> 4.8 (389)</div>
              <div class="product-bottom">
                <div class="price"><span class="now">$139</span></div>
                <button class="add-btn" data-name="Vertex Running Shoes"><i class="fa-solid fa-plus"></i> Add</button>
              </div>
            </div>
          </article>

          <!-- 7 -->
          <article class="product-card" data-category="lifestyle" data-price="89" data-title="Terra Everyday Backpack">
            <div class="product-media" style="--g1:#e7f5ff;--g2:#d0ebff;--ic:#1971c2">
              <button class="wish-btn" aria-label="Add Terra Everyday Backpack to wishlist"><i class="fa-regular fa-heart"></i></button>
              <i class="fa-solid fa-bag-shopping"></i>
            </div>
            <div class="product-body">
              <span class="product-cat">Lifestyle</span>
              <h3 class="product-title">Terra Everyday Backpack</h3>
              <div class="product-rating"><span class="stars">★★★★☆</span> 4.4 (73)</div>
              <div class="product-bottom">
                <div class="price"><span class="now">$89</span></div>
                <button class="add-btn" data-name="Terra Everyday Backpack"><i class="fa-solid fa-plus"></i> Add</button>
              </div>
            </div>
          </article>

          <!-- 8 -->
          <article class="product-card" data-category="desk" data-price="59" data-title="Orbit Wireless Mouse">
            <div class="product-media" style="--g1:#f1f3f5;--g2:#e9ecef;--ic:#495057">
              <button class="wish-btn" aria-label="Add Orbit Wireless Mouse to wishlist"><i class="fa-regular fa-heart"></i></button>
              <i class="fa-solid fa-computer-mouse"></i>
            </div>
            <div class="product-body">
              <span class="product-cat">Desk setup</span>
              <h3 class="product-title">Orbit Wireless Mouse</h3>
              <div class="product-rating"><span class="stars">★★★★☆</span> 4.6 (212)</div>
              <div class="product-bottom">
                <div class="price"><span class="now">$59</span></div>
                <button class="add-btn" data-name="Orbit Wireless Mouse"><i class="fa-solid fa-plus"></i> Add</button>
              </div>
            </div>
          </article>

          <!-- Empty state -->
          <div class="empty-state" id="emptyState" hidden>
            <i class="fa-regular fa-face-frown"></i>
            No products match your search or filter. Try clearing the filters.
          </div>

        </div>
      </div>

    </div>
  </section>

  <!-- ===== Features ===== -->
  <section class="features">
    <div class="wrap">
      <div class="feature-band">
        <div class="feature-item">
          <i class="fa-solid fa-truck-fast"></i>
          <div><strong>Free delivery</strong><span>On orders over $75</span></div>
        </div>
        <div class="feature-item">
          <i class="fa-solid fa-rotate-left"></i>
          <div><strong>30-day returns</strong><span>No questions asked</span></div>
        </div>
        <div class="feature-item">
          <i class="fa-solid fa-shield-halved"></i>
          <div><strong>Secure checkout</strong><span>256-bit encryption</span></div>
        </div>
        <div class="feature-item">
          <i class="fa-solid fa-headset"></i>
          <div><strong>Real support</strong><span>Humans, 7 days a week</span></div>
        </div>
      </div>
    </div>
  </section>

  <!-- ===== Newsletter ===== -->
  <section class="newsletter">
    <div class="wrap">
      <div class="nl-card">
        <div>
          <h2>Get 10% off your first order</h2>
          <p>Join for early access to new arrivals, restocks and members-only pricing. No spam, ever.</p>
        </div>
        <form class="nl-form" onsubmit="event.preventDefault(); this.reset();">
          <input type="email" placeholder="you@example.com" aria-label="Email address" required>
          <button type="submit">Subscribe</button>
        </form>
      </div>
    </div>
  </section>

</main>

<!-- ===== Footer ===== -->
<footer class="site-footer">
  <div class="wrap">
    <div class="footer-grid">
      <div class="footer-brand">
        <a href="#" class="logo">
          <span class="logo-mark" aria-hidden="true">N</span>
          NexusShop
        </a>
        <p>Thoughtfully designed everyday products, made to last and priced fairly.</p>
        <div class="socials">
          <a href="#" aria-label="Instagram"><i class="fa-brands fa-instagram"></i></a>
          <a href="#" aria-label="X"><i class="fa-brands fa-x-twitter"></i></a>
          <a href="#" aria-label="YouTube"><i class="fa-brands fa-youtube"></i></a>
        </div>
      </div>

      <div class="footer-col">
        <h4>Shop</h4>
        <ul>
          <li><a href="#shop">All products</a></li>
          <li><a href="#">New arrivals</a></li>
          <li><a href="#">Best sellers</a></li>
          <li><a href="#">Gift cards</a></li>
        </ul>
      </div>

      <div class="footer-col">
        <h4>Support</h4>
        <ul>
          <li><a href="#">Shipping &amp; delivery</a></li>
          <li><a href="#">Returns</a></li>
          <li><a href="#">Track your order</a></li>
          <li><a href="#">Contact us</a></li>
        </ul>
      </div>

      <div class="footer-col">
        <h4>Company</h4>
        <ul>
          <li><a href="#">About us</a></li>
          <li><a href="#">Careers</a></li>
          <li><a href="#">Privacy policy</a></li>
          <li><a href="#">Terms of service</a></li>
        </ul>
      </div>
    </div>

    <div class="footer-bottom">
      <span>© 2025 NexusShop. All rights reserved.</span>
      <span>Secure payments by <i class="fa-brands fa-cc-visa"></i> <i class="fa-brands fa-cc-mastercard"></i> <i class="fa-brands fa-cc-paypal"></i></span>
    </div>
  </div>
</footer>

<!-- ===== Toast ===== -->
<div class="toast" id="toast" role="status" aria-live="polite">
  <i class="fa-solid fa-circle-check"></i>
  <span>Added to cart</span>
</div>

<script>
/* ---------- Cart ---------- */
let cart = 0;
const cartCount = document.getElementById('cartCount');
const toast = document.getElementById('toast');
const toastText = toast.querySelector('span');
let toastTimer;

function showToast(message){
  toastText.textContent = message;
  toast.classList.add('show');
  clearTimeout(toastTimer);
  toastTimer = setTimeout(() => toast.classList.remove('show'), 2200);
}

document.querySelectorAll('.add-btn').forEach(btn => {
  btn.addEventListener('click', () => {
    cart++;
    cartCount.textContent = cart;
    cartCount.classList.add('pop');
    setTimeout(() => cartCount.classList.remove('pop'), 260);
    showToast(btn.dataset.name + ' added to cart');
  });
});

/* ---------- Wishlist ---------- */
document.querySelectorAll('.wish-btn').forEach(btn => {
  btn.addEventListener('click', () => {
    btn.classList.toggle('is-on');
    const on = btn.classList.contains('is-on');
    btn.innerHTML = `<i class="fa-${on ? 'solid' : 'regular'} fa-heart"></i>`;
    showToast(on ? 'Saved to wishlist' : 'Removed from wishlist');
  });
});

/* ---------- Product filtering / sorting ---------- */
const grid = document.getElementById('productGrid');
const cards = Array.from(grid.querySelectorAll('.product-card'));
const originalOrder = [...cards];
const emptyState = document.getElementById('emptyState');
const headerSearch = document.getElementById('headerSearch');
const heroSearch = document.getElementById('heroSearch');
const sortSelect = document.getElementById('sortSelect');
const clearFilters = document.getElementById('clearFilters');
let searchTerm = '';

function getCategory(){
  return document.querySelector('input[name="category"]:checked').value;
}

function applyFilters(){
  const cat = getCategory();
  let visible = 0;

  cards.forEach(card => {
    const matchCat = cat === 'all' || card.dataset.category === cat;
    const matchSearch = !searchTerm || card.dataset.title.toLowerCase().includes(searchTerm);
    const show = matchCat && matchSearch;
    card.hidden = !show;
    if (show) visible++;
  });

  emptyState.hidden = visible > 0;
}

function applySort(){
  const value = sortSelect.value;
  let sorted = [...originalOrder];

  if (value === 'price-low') {
    sorted.sort((a, b) => Number(a.dataset.price) - Number(b.dataset.price));
  } else if (value === 'price-high') {
    sorted.sort((a, b) => Number(b.dataset.price) - Number(a.dataset.price));
  }

  sorted.forEach(card => grid.appendChild(card));
}

function updateSearch(value, source){
  searchTerm = value.trim().toLowerCase();
  if (source !== headerSearch) headerSearch.value = value;
  if (source !== heroSearch) heroSearch.value = value;
  applyFilters();
}

/* Search inputs */
headerSearch.addEventListener('input', e => updateSearch(e.target.value, headerSearch));
heroSearch.addEventListener('input', e => updateSearch(e.target.value, heroSearch));

document.getElementById('heroSearchForm').addEventListener('submit', e => {
  e.preventDefault();
  updateSearch(heroSearch.value, heroSearch);
  document.getElementById('shop').scrollIntoView({ behavior: 'smooth', block: 'start' });
});

/* Category radios */
document.querySelectorAll('input[name="category"]').forEach(radio => {
  radio.addEventListener('change', applyFilters);
});

/* Category tiles */
document.querySelectorAll('.cat-card').forEach(btn => {
  btn.addEventListener('click', () => {
    const cat = btn.dataset.category;
    const radio = document.querySelector(`input[name="category"][value="${cat}"]`);
    if (radio) {
      radio.checked = true;
      applyFilters();
    }
    document.getElementById('shop').scrollIntoView({ behavior: 'smooth', block: 'start' });
  });
});

/* Sort */
sortSelect.addEventListener('change', () => {
  applySort();
  applyFilters();
});

/* Clear */
clearFilters.addEventListener('click', () => {
  document.querySelector('input[name="category"][value="all"]').checked = true;
  updateSearch('', headerSearch);
  sortSelect.value = 'featured';
  applySort();
  applyFilters();
  showToast('Filters cleared');
});

/* Initialise */
applySort();
applyFilters();
</script>
</body>
</html>
