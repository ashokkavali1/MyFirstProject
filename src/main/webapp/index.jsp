<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8" />
<meta name="viewport" content="width=device-width,initial-scale=1" />
<title>AB Shoppy — Premium Everyday Essentials</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Outfit:wght@500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" crossorigin="anonymous">

<style>
/* ========== TOKENS ========== */
:root{
  --bg:#f7f6fb;
  --bg-alt:#f0eef8;
  --card:#ffffff;
  --ink:#1c1b2e;
  --ink-2:#5a5872;
  --ink-3:#918fa8;
  --line:#eceaf4;

  --primary:#4f46e5;
  --primary-dark:#3f37c9;
  --primary-soft:#eeecfd;
  --accent:#f59e0b;
  --accent-dark:#d97706;
  --accent-soft:#fef3d7;
  --success:#10b981;
  --danger:#ef4444;

  --radius-xl:24px;
  --radius-lg:18px;
  --radius-md:12px;
  --radius-pill:999px;

  --shadow-xs:0 1px 2px rgba(28,27,46,.04);
  --shadow-sm:0 2px 8px rgba(28,27,46,.06);
  --shadow-md:0 12px 28px -12px rgba(28,27,46,.16);
  --shadow-lg:0 24px 48px -16px rgba(79,70,229,.24);

  --t:.24s cubic-bezier(.4,0,.2,1);
  --maxw:1240px;
}

*,*::before,*::after{box-sizing:border-box;margin:0;padding:0}
html{scroll-behavior:smooth}
body{
  font-family:'Plus Jakarta Sans',system-ui,-apple-system,sans-serif;
  font-size:15px;line-height:1.55;
  color:var(--ink);background:var(--bg);
  -webkit-font-smoothing:antialiased;
}
a{color:inherit;text-decoration:none}
img{display:block;max-width:100%}
button{cursor:pointer;font-family:inherit;border:0;background:none;color:inherit}
input,select{font-family:inherit}
ul{list-style:none}
[hidden]{display:none!important}

:focus-visible{outline:2px solid var(--primary);outline-offset:3px;border-radius:4px}

.wrap{width:100%;max-width:var(--maxw);margin-inline:auto;padding-inline:24px}

/* ========== BUTTONS ========== */
.btn{
  display:inline-flex;align-items:center;justify-content:center;gap:8px;
  padding:12px 26px;font-size:14px;font-weight:600;
  border-radius:var(--radius-pill);transition:var(--t);
  white-space:nowrap;border:2px solid transparent;
}
.btn-primary{background:var(--primary);color:#fff;box-shadow:0 8px 20px -8px rgba(79,70,229,.55)}
.btn-primary:hover{background:var(--primary-dark);transform:translateY(-2px);box-shadow:0 12px 28px -8px rgba(79,70,229,.65)}
.btn-accent{background:var(--accent);color:#fff;box-shadow:0 8px 20px -8px rgba(245,158,11,.55)}
.btn-accent:hover{background:var(--accent-dark);transform:translateY(-2px)}
.btn-ghost{background:rgba(255,255,255,.14);color:#fff;border-color:rgba(255,255,255,.28);backdrop-filter:blur(6px)}
.btn-ghost:hover{background:rgba(255,255,255,.24);border-color:rgba(255,255,255,.5);transform:translateY(-2px)}

/* ========== TOP NOTE ========== */
.top-note{
  background:var(--primary);color:#f4f1ea;
  font-size:.8125rem;text-align:center;padding:9px 16px;
}
.top-note i{color:#fcd34d;margin-right:6px}

/* ========== HEADER ========== */
.site-header{
  position:sticky;top:0;z-index:100;
  background:rgba(255,255,255,.85);
  backdrop-filter:saturate(180%) blur(16px);
  -webkit-backdrop-filter:saturate(180%) blur(16px);
  border-bottom:1px solid var(--line);
}
.header-inner{
  display:flex;align-items:center;justify-content:space-between;
  gap:16px;min-height:72px;padding-block:12px;
}
.header-left{display:flex;align-items:center;gap:12px}

.brand{
  display:inline-flex;align-items:center;gap:10px;
  font-family:'Outfit',sans-serif;font-weight:800;font-size:22px;
  letter-spacing:-.5px;color:var(--ink);flex-shrink:0;
}
.brand-logo{
  display:grid;place-items:center;width:40px;height:40px;
  border-radius:12px;
  background:linear-gradient(135deg,var(--primary),#7c6ff0);
  color:#fff;font-size:18px;
  box-shadow:0 6px 16px -6px rgba(79,70,229,.6);
}
.brand .accent{color:var(--primary)}
.brand small{
  display:block;font-family:'Plus Jakarta Sans',sans-serif;
  font-size:10px;font-weight:600;letter-spacing:1.5px;
  color:var(--ink-3);text-transform:uppercase;margin-top:-2px;
}

.nav ul{display:flex;gap:2px;align-items:center}
.nav li a{
  display:flex;align-items:center;gap:7px;
  padding:9px 15px;border-radius:var(--radius-pill);
  font-weight:500;font-size:14px;color:var(--ink-2);
  transition:var(--t);
}
.nav li a i{font-size:13px}
.nav li a:hover{background:var(--bg-alt);color:var(--ink)}
.nav li a.active{background:var(--primary-soft);color:var(--primary);font-weight:600}

.search-wrap{
  display:flex;align-items:center;
  background:var(--bg-alt);border-radius:var(--radius-pill);
  padding:0 6px 0 16px;border:2px solid transparent;
  transition:var(--t);min-width:220px;
}
.search-wrap:focus-within{
  border-color:var(--primary);background:#fff;
  box-shadow:0 0 0 4px rgba(79,70,229,.10);
}
.search-wrap .search-icon{color:var(--ink-3);font-size:14px}
.search-wrap input{
  border:0;background:transparent;outline:none;
  width:100%;padding:10px;font-size:14px;color:var(--ink);
}
.search-wrap input::placeholder{color:var(--ink-3)}
.search-wrap button{
  width:32px;height:32px;border-radius:50%;
  background:var(--primary);color:#fff;font-size:13px;
  display:grid;place-items:center;transition:var(--t);
}
.search-wrap button:hover{background:var(--primary-dark)}

.actions{display:flex;align-items:center;gap:4px;flex-shrink:0}
.icon-btn{
  position:relative;width:42px;height:42px;
  display:grid;place-items:center;border-radius:50%;
  font-size:17px;color:var(--ink-2);transition:var(--t);
}
.icon-btn:hover{background:var(--bg-alt);color:var(--primary)}
.cart-count{
  position:absolute;top:2px;right:2px;
  background:var(--accent);color:#fff;
  font-size:10px;font-weight:700;
  min-width:18px;height:18px;padding:0 5px;
  border-radius:var(--radius-pill);display:grid;place-items:center;
  border:2px solid #fff;transition:transform .2s;
}
.cart-count.pop{transform:scale(1.35)}

.mobile-toggle{
  display:none;width:42px;height:42px;border-radius:12px;
  background:var(--bg-alt);font-size:18px;color:var(--ink);
  transition:var(--t);
}
.mobile-toggle:hover{background:var(--primary-soft);color:var(--primary)}

#mobileMenu{display:none;background:#fff;border-top:1px solid var(--line);padding:12px 0 18px}
#mobileMenu ul{display:flex;flex-direction:column;gap:4px}
#mobileMenu ul li a{
  display:flex;align-items:center;gap:12px;
  padding:12px 16px;border-radius:var(--radius-md);
  font-weight:500;color:var(--ink);transition:var(--t);
}
#mobileMenu ul li a:hover{background:var(--bg-alt)}
#mobileMenu ul li a i{width:20px;color:var(--primary)}

/* ========== HERO ========== */
.hero{
  position:relative;margin:20px 24px 0;border-radius:var(--radius-xl);
  overflow:hidden;color:#fff;
  background:
    radial-gradient(1200px 500px at 80% -20%,rgba(124,111,240,.55),transparent 60%),
    radial-gradient(900px 400px at -10% 120%,rgba(245,158,11,.28),transparent 55%),
    linear-gradient(135deg,#1e1b4b 0%,#312e81 55%,#4f46e5 100%);
}
.hero::before{
  content:'';position:absolute;inset:0;pointer-events:none;opacity:.5;
  background-image:
    radial-gradient(circle at 20% 30%,rgba(255,255,255,.06) 0,transparent 2px),
    radial-gradient(circle at 70% 60%,rgba(255,255,255,.05) 0,transparent 2px);
  background-size:60px 60px;
}
.hero-inner{
  position:relative;z-index:1;
  display:grid;grid-template-columns:1.1fr .9fr;
  gap:40px;align-items:center;padding:64px;min-height:480px;
}
.badge-pill{
  display:inline-flex;align-items:center;gap:8px;
  background:rgba(245,158,11,.18);color:#fcd34d;
  padding:6px 16px;border-radius:var(--radius-pill);
  font-size:12px;font-weight:700;letter-spacing:.4px;
  text-transform:uppercase;margin-bottom:22px;
  border:1px solid rgba(245,158,11,.32);
}
.hero h1{
  font-family:'Outfit',sans-serif;
  font-size:clamp(36px,4.5vw,56px);font-weight:800;
  line-height:1.05;letter-spacing:-1.5px;margin-bottom:18px;
}
.hero h1 .grad{
  background:linear-gradient(120deg,#fcd34d,#f59e0b);
  -webkit-background-clip:text;background-clip:text;
  -webkit-text-fill-color:transparent;
}
.hero p{
  color:rgba(255,255,255,.78);font-size:16px;
  max-width:480px;line-height:1.65;margin-bottom:30px;
}
.hero .actions-row{display:flex;gap:12px;flex-wrap:wrap;margin-bottom:34px}
.hero-stats{display:flex;gap:36px;flex-wrap:wrap}
.hero-stat strong{
  display:block;font-family:'Outfit',sans-serif;
  font-size:24px;font-weight:700;letter-spacing:-.5px;
}
.hero-stat span{font-size:12px;color:rgba(255,255,255,.6)}

.hero-visual{position:relative;display:flex;justify-content:center}
.hero-product{
  position:relative;width:100%;max-width:380px;
  aspect-ratio:1/1.05;border-radius:var(--radius-xl);
  background:rgba(255,255,255,.08);
  border:1px solid rgba(255,255,255,.16);
  backdrop-filter:blur(14px);overflow:hidden;
  box-shadow:0 30px 60px -20px rgba(0,0,0,.5);
}
.hero-product img{width:100%;height:100%;object-fit:cover}
.hero-product .hp-tag{
  position:absolute;left:16px;bottom:16px;
  background:rgba(255,255,255,.95);color:var(--ink);
  padding:10px 16px;border-radius:var(--radius-md);
  font-size:12px;font-weight:700;box-shadow:var(--shadow-md);
}
.hero-product .hp-tag span{
  display:block;font-size:10px;font-weight:600;
  color:var(--ink-2);margin-top:2px;
}

/* ========== SECTIONS ========== */
.section{padding:56px 0}
.section-header{
  display:flex;align-items:flex-end;justify-content:space-between;
  gap:16px;margin-bottom:30px;flex-wrap:wrap;
}
.section-header h2{
  font-family:'Outfit',sans-serif;font-size:28px;
  font-weight:700;letter-spacing:-.6px;
}
.section-header p{color:var(--ink-2);margin-top:4px;font-size:14px}
.view-all{
  display:inline-flex;align-items:center;gap:6px;
  font-weight:600;color:var(--primary);font-size:14px;
  padding:10px 18px;border-radius:var(--radius-pill);
  background:var(--primary-soft);transition:var(--t);
}
.view-all:hover{gap:10px;background:#e2dffc}

/* ========== CATEGORY TILES ========== */
.cat-grid{display:grid;grid-template-columns:repeat(5,1fr);gap:14px}
.cat-card{
  display:flex;align-items:center;gap:12px;
  padding:16px;text-align:left;background:var(--card);
  border:1px solid var(--line);border-radius:var(--radius-lg);
  transition:transform .16s,border-color .16s,box-shadow .16s;
}
.cat-card:hover{transform:translateY(-3px);border-color:var(--primary);box-shadow:var(--shadow-md)}
.cat-icon{
  display:grid;place-items:center;width:44px;height:44px;
  border-radius:12px;background:var(--primary-soft);
  color:var(--primary);font-size:16px;flex-shrink:0;
  transition:var(--t);
}
.cat-card:hover .cat-icon{background:var(--primary);color:#fff;transform:rotate(-6deg)}
.cat-card strong{display:block;font-size:14px;font-weight:700;line-height:1.2}
.cat-card span{display:block;font-size:12px;color:var(--ink-3);margin-top:2px}

/* ========== SHOP LAYOUT ========== */
.shop{padding-bottom:clamp(44px,6vw,72px)}
.shop-layout{
  display:grid;grid-template-columns:236px 1fr;
  gap:clamp(22px,3vw,36px);align-items:start;
}

/* Sidebar */
.filters{
  position:sticky;top:96px;padding:20px;
  background:var(--card);border:1px solid var(--line);
  border-radius:var(--radius-lg);
}
.filter-group + .filter-group{
  margin-top:22px;padding-top:20px;border-top:1px solid var(--line);
}
.filter-group h3{
  font-family:'Plus Jakarta Sans',sans-serif;
  font-size:.6875rem;font-weight:700;letter-spacing:.1em;
  text-transform:uppercase;color:var(--ink-3);margin-bottom:10px;
}
.radio-list{display:flex;flex-direction:column;gap:4px}
.radio-list label{
  display:flex;align-items:center;gap:10px;
  padding:9px 10px;font-size:.875rem;font-weight:500;
  color:var(--ink-2);border-radius:9px;cursor:pointer;
  transition:background .14s,color .14s;
}
.radio-list label:hover{background:var(--bg);color:var(--ink)}
.radio-list input{width:16px;height:16px;accent-color:var(--primary);flex-shrink:0}
.radio-list .count{margin-left:auto;font-size:.75rem;color:var(--ink-3)}
.sort-select{
  width:100%;padding:10px 12px;font-size:.875rem;
  color:var(--ink);background:var(--bg);
  border:1px solid var(--line);border-radius:9px;
}
.clear-btn{
  display:inline-flex;align-items:center;gap:7px;
  margin-top:18px;font-size:.8125rem;font-weight:600;
  color:var(--accent);
}
.clear-btn:hover{text-decoration:underline}

/* Product grid */
.shop-main{min-width:0}
.shop-top{
  display:flex;flex-wrap:wrap;align-items:center;
  justify-content:space-between;gap:12px;margin-bottom:18px;
}
.shop-top h2{font-family:'Outfit',sans-serif;font-size:clamp(1.5rem,2.6vw,1.875rem);font-weight:700;letter-spacing:-.4px}
.shop-top p{font-size:.875rem;color:var(--ink-2);margin-top:3px}
.product-grid{
  display:grid;grid-template-columns:repeat(auto-fill,minmax(220px,1fr));
  gap:18px;
}

.product-card{
  display:flex;flex-direction:column;
  background:var(--card);border:1px solid var(--line);
  border-radius:var(--radius-lg);overflow:hidden;
  transition:transform .2s,box-shadow .2s,border-color .2s;
}
.product-card:hover{transform:translateY(-4px);border-color:transparent;box-shadow:var(--shadow-md)}
.product-card[hidden]{display:none}

.product-media{
  position:relative;aspect-ratio:4/3;
  display:grid;place-items:center;
  background:linear-gradient(145deg,var(--g1,#eef2ff),var(--g2,#dbe4ff));
}
.product-media > i{
  font-size:2.5rem;color:var(--ic,var(--primary));opacity:.9;
  transition:transform .25s ease;
}
.product-card:hover .product-media > i{transform:scale(1.08)}

.product-badge{
  position:absolute;top:10px;left:10px;
  padding:4px 10px;font-size:.6875rem;font-weight:700;
  letter-spacing:.05em;text-transform:uppercase;
  border-radius:var(--radius-pill);
  background:var(--primary);color:#fff;
}
.product-badge.sale{background:var(--accent)}

.wish-btn{
  position:absolute;top:9px;right:9px;
  width:32px;height:32px;display:grid;place-items:center;
  border-radius:50%;background:rgba(255,255,255,.95);
  color:var(--ink-2);font-size:.75rem;
  box-shadow:var(--shadow-xs);
  transition:color .15s,transform .15s;
}
.wish-btn:hover{color:var(--danger);transform:scale(1.08)}
.wish-btn.is-on{color:var(--danger)}

.product-body{display:flex;flex-direction:column;flex:1;gap:6px;padding:14px 14px 16px}
.product-cat{
  font-size:.6875rem;font-weight:700;letter-spacing:.08em;
  text-transform:uppercase;color:var(--ink-3);
}
.product-title{
  font-family:'Plus Jakarta Sans',sans-serif;
  font-size:.9375rem;font-weight:600;line-height:1.3;
  letter-spacing:-.005em;
  display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;overflow:hidden;
}
.product-rating{display:flex;align-items:center;gap:6px;font-size:.75rem;color:var(--ink-2)}
.stars{color:var(--accent);font-size:.6875rem;letter-spacing:1px}

.product-bottom{
  display:flex;align-items:center;justify-content:space-between;
  gap:8px;margin-top:auto;padding-top:6px;
}
.price .now{font-size:1.0625rem;font-weight:700;letter-spacing:-.02em}
.price .was{margin-left:6px;font-size:.8125rem;color:var(--ink-3);text-decoration:line-through}
.add-btn{
  display:inline-flex;align-items:center;gap:6px;
  padding:9px 14px;font-size:.8125rem;font-weight:600;
  color:#fff;background:var(--primary);
  border-radius:var(--radius-pill);transition:background .16s,transform .12s;
  white-space:nowrap;
}
.add-btn:hover{background:var(--primary-dark)}
.add-btn:active{transform:scale(.97)}
.add-btn.added{background:var(--success)}

.empty-state{
  grid-column:1/-1;padding:48px 20px;text-align:center;
  color:var(--ink-2);background:var(--card);
  border:1px dashed var(--line);border-radius:var(--radius-lg);
}
.empty-state i{display:block;font-size:1.625rem;color:var(--ink-3);margin-bottom:10px}

/* ========== FEATURE BAND ========== */
.features{padding-block:clamp(20px,3vw,32px)}
.feature-band{
  display:grid;grid-template-columns:repeat(4,1fr);gap:20px;
  padding:clamp(24px,3.5vw,38px);background:var(--primary);
  border-radius:var(--radius-xl);color:#f4f1ea;
}
.feature-item{display:flex;align-items:center;gap:13px}
.feature-item i{
  display:grid;place-items:center;width:42px;height:42px;
  border-radius:12px;background:rgba(255,255,255,.12);
  color:#fcd34d;font-size:1rem;flex-shrink:0;
}
.feature-item strong{display:block;font-size:.875rem;font-weight:600}
.feature-item span{display:block;font-size:.75rem;color:rgba(244,241,234,.65)}

/* ========== DEAL ========== */
.deal-wrap{
  display:flex;background:var(--card);
  border-radius:var(--radius-xl);overflow:hidden;
  border:1px solid var(--line);box-shadow:var(--shadow-sm);
}
.deal-wrap .deal-img{flex:0 0 46%;min-height:340px;background:var(--bg-alt)}
.deal-wrap .deal-img img{width:100%;height:100%;object-fit:cover}
.deal-content{
  flex:1;padding:44px 48px;
  display:flex;flex-direction:column;justify-content:center;
}
.deal-content .tag{
  display:inline-flex;align-items:center;gap:6px;
  background:var(--accent-soft);color:var(--accent-dark);
  padding:6px 14px;border-radius:var(--radius-pill);
  font-size:11px;font-weight:700;text-transform:uppercase;
  letter-spacing:.6px;align-self:flex-start;margin-bottom:14px;
}
.deal-content h3{
  font-family:'Outfit',sans-serif;font-size:30px;
  font-weight:700;margin-bottom:8px;letter-spacing:-.6px;
}
.deal-content .desc{color:var(--ink-2);margin-bottom:20px;line-height:1.6}
.deal-content .price-big{
  font-family:'Outfit',sans-serif;font-size:34px;
  font-weight:800;color:var(--ink);letter-spacing:-1px;
}
.deal-content .price-big .old{
  font-size:18px;font-weight:500;color:var(--ink-3);
  text-decoration:line-through;margin-left:10px;
}
.deal-content .stock{font-size:14px;color:var(--ink-2);margin:6px 0 18px}
.deal-content .stock strong{color:var(--danger)}

.timer-grid{display:flex;gap:10px;margin-bottom:22px}
.timer-box{
  background:var(--bg-alt);border:1px solid var(--line);
  padding:10px 14px;border-radius:var(--radius-md);
  min-width:64px;text-align:center;
}
.timer-box .num{
  font-family:'Outfit',sans-serif;font-size:24px;
  font-weight:700;line-height:1.1;color:var(--ink);
}
.timer-box .label{
  font-size:10px;color:var(--ink-3);
  text-transform:uppercase;letter-spacing:.8px;
  font-weight:600;margin-top:2px;
}

/* ========== TESTIMONIALS ========== */
.testimonials-scroll{
  display:flex;gap:18px;overflow-x:auto;
  padding:6px 4px 18px;scroll-snap-type:x mandatory;
}
.testimonials-scroll::-webkit-scrollbar{height:4px}
.testimonials-scroll::-webkit-scrollbar-thumb{background:var(--primary-soft);border-radius:var(--radius-pill)}
.testimonial-card{
  flex:0 0 340px;background:var(--card);
  border-radius:var(--radius-lg);padding:24px;
  border:1px solid var(--line);scroll-snap-align:start;
  transition:var(--t);
}
.testimonial-card:hover{box-shadow:var(--shadow-sm);border-color:var(--primary-soft)}
.testimonial-card .stars{color:var(--accent);font-size:15px;letter-spacing:2px;margin-bottom:12px}
.testimonial-card blockquote{
  font-size:14px;line-height:1.65;color:var(--ink);
  margin-bottom:16px;font-style:italic;
}
.testimonial-card .author{display:flex;align-items:center;gap:12px}
.testimonial-card .avatar{
  width:44px;height:44px;border-radius:50%;object-fit:cover;
  background:var(--bg-alt);border:2px solid var(--primary-soft);
}
.testimonial-card .name{font-weight:700;font-size:14px}
.testimonial-card .role{font-size:12px;color:var(--ink-3)}

/* ========== NEWSLETTER ========== */
.newsletter-wrap{
  background:
    radial-gradient(600px 300px at 85% 0%,rgba(124,111,240,.4),transparent 60%),
    linear-gradient(135deg,#1e1b4b,#4f46e5);
  border-radius:var(--radius-xl);padding:48px 56px;
  color:#fff;display:flex;align-items:center;
  justify-content:space-between;gap:32px;flex-wrap:wrap;
}
.newsletter-wrap h3{
  font-family:'Outfit',sans-serif;font-size:26px;
  font-weight:700;margin-bottom:6px;letter-spacing:-.4px;
}
.newsletter-wrap p{opacity:.78;font-size:14px}
.newsletter-wrap form{
  display:flex;gap:8px;flex-wrap:wrap;flex:1;max-width:480px;
}
.newsletter-wrap input{
  flex:1;min-width:200px;padding:14px 20px;
  border-radius:var(--radius-pill);border:0;
  font-size:14px;background:rgba(255,255,255,.12);
  color:#fff;outline:2px solid transparent;transition:var(--t);
}
.newsletter-wrap input::placeholder{color:rgba(255,255,255,.5)}
.newsletter-wrap input:focus{outline-color:var(--accent);background:rgba(255,255,255,.18)}
.newsletter-wrap button{
  padding:14px 30px;border-radius:var(--radius-pill);
  font-weight:600;font-size:14px;color:#fff;
  background:var(--accent);transition:var(--t);
}
.newsletter-wrap button:hover{background:var(--accent-dark)}
#newsletterMsg{margin-top:12px;font-size:13px;width:100%;display:none}

/* ========== FOOTER ========== */
.site-footer{
  margin-top:20px;padding:52px 0 28px;
  background:var(--card);border-top:1px solid var(--line);
}
.footer-grid{
  display:grid;grid-template-columns:2fr 1fr 1fr 1fr;
  gap:40px;margin-bottom:34px;
}
.footer-brand p{
  color:var(--ink-2);font-size:14px;max-width:300px;
  line-height:1.65;margin:12px 0 16px;
}
.socials{display:flex;gap:8px}
.socials a{
  width:38px;height:38px;border-radius:12px;
  background:var(--bg-alt);display:grid;place-items:center;
  color:var(--ink-2);font-size:14px;transition:var(--t);
}
.socials a:hover{background:var(--primary);color:#fff;transform:translateY(-2px)}
.footer-col h5{
  font-family:'Outfit',sans-serif;font-weight:700;
  font-size:14px;margin-bottom:14px;color:var(--ink);
}
.footer-col ul{display:flex;flex-direction:column;gap:9px}
.footer-col a{color:var(--ink-2);font-size:14px;transition:var(--t)}
.footer-col a:hover{color:var(--primary)}
.footer-bottom{
  text-align:center;padding-top:22px;
  border-top:1px solid var(--line);
  color:var(--ink-3);font-size:13px;
}

/* ========== TOAST ========== */
.toast{
  position:fixed;left:50%;bottom:24px;z-index:120;
  display:flex;align-items:center;gap:10px;
  padding:12px 20px;font-size:.875rem;font-weight:500;
  color:#fff;background:var(--ink);
  border-radius:var(--radius-pill);
  box-shadow:var(--shadow-lg);
  transform:translate(-50%,140%);opacity:0;
  transition:transform .32s cubic-bezier(.2,.9,.3,1.2),opacity .25s;
  pointer-events:none;
}
.toast.show{transform:translate(-50%,0);opacity:1}
.toast i{color:#7dda9a}

/* ========== RESPONSIVE ========== */
@media (max-width:1100px){
  .products-grid,.product-grid{grid-template-columns:repeat(3,1fr)}
  .cat-grid{grid-template-columns:repeat(3,1fr)}
  .footer-grid{grid-template-columns:1fr 1fr;gap:28px}
  .hero-inner{padding:48px 40px}
}
@media (max-width:1040px){
  .shop-layout{grid-template-columns:1fr}
  .filters{position:static}
  .feature-band{grid-template-columns:repeat(2,1fr)}
}
@media (max-width:900px){
  .hero-inner{grid-template-columns:1fr;padding:44px 32px;min-height:auto}
  .hero-visual{order:-1}
  .hero-product{max-width:320px}
  .nav{display:none}
  .mobile-toggle{display:grid;place-items:center}
  .deal-wrap{flex-direction:column}
  .deal-wrap .deal-img{flex:0 0 240px;min-height:0}
  .deal-content{padding:28px 30px}
  .newsletter-wrap{padding:36px 28px;flex-direction:column;text-align:center}
  .newsletter-wrap form{max-width:100%}
}
@media (max-width:720px){
  .wrap{padding-inline:18px}
  .product-grid{grid-template-columns:repeat(2,1fr);gap:14px}
  .cat-grid{grid-template-columns:repeat(2,1fr);gap:12px}
  .hero{margin:12px 12px 0;border-radius:var(--radius-lg)}
  .hero h1{font-size:32px;letter-spacing:-.8px}
  .hero p{font-size:14px}
  .hero-stats{gap:24px}
  .hero-stat strong{font-size:20px}
  .section{padding:40px 0}
  .section-header h2{font-size:22px}
  .deal-content h3{font-size:24px}
  .deal-content .price-big{font-size:28px}
  .timer-box{min-width:54px;padding:8px 10px}
  .timer-box .num{font-size:19px}
  .footer-grid{grid-template-columns:1fr;gap:22px}
  .search-wrap{min-width:150px}
  .testimonial-card{flex:0 0 280px}
}
@media (max-width:520px){
  .header-inner{flex-wrap:wrap}
  .search-wrap{order:3;flex-basis:100%;margin-top:4px}
  .brand{font-size:19px}
  .brand small{font-size:9px;letter-spacing:1.2px}
  .product-grid{gap:10px}
  .product-body{padding:12px}
  .product-title{font-size:13px}
  .price .now{font-size:15px}
  .add-btn{font-size:12px;padding:8px 11px}
  .cat-card{padding:14px 10px}
  .cat-icon{width:40px;height:40px;font-size:14px;border-radius:10px}
  .cat-card strong{font-size:12px}
  .hero-inner{padding:32px 22px}
  .hero h1{font-size:26px}
  .hero .actions-row .btn{padding:10px 18px;font-size:13px}
  .newsletter-wrap{padding:26px 20px}
  .newsletter-wrap h3{font-size:20px}
  .timer-box{min-width:46px;padding:6px 8px}
  .timer-box .num{font-size:16px}
  .timer-box .label{font-size:9px}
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
    <div class="header-left">
      <button class="mobile-toggle" id="mobileToggle" aria-label="Toggle menu">
        <i class="fas fa-bars"></i>
      </button>
      <a class="brand" href="#" aria-label="AB Shoppy home">
        <span class="brand-logo"><i class="fas fa-bag-shopping"></i></span>
        <span>
          AB <span class="accent">Shoppy</span>
          <small>Premium Essentials</small>
        </span>
      </a>
    </div>

    <nav class="nav" aria-label="Main navigation">
      <ul>
        <li><a href="#" class="active"><i class="fas fa-house"></i> Home</a></li>
        <li><a href="#categories"><i class="fas fa-grid-2"></i> Categories</a></li>
        <li><a href="#shop"><i class="fas fa-fire"></i> Trending</a></li>
        <li><a href="#deals"><i class="fas fa-tag"></i> Deals</a></li>
        <li><a href="#reviews"><i class="fas fa-star"></i> Reviews</a></li>
      </ul>
    </nav>

    <div style="display:flex;align-items:center;gap:10px">
      <div class="search-wrap" role="search">
        <i class="fas fa-magnifying-glass search-icon" aria-hidden="true"></i>
        <input type="search" id="headerSearch" placeholder="Search products…" aria-label="Search">
        <button id="searchBtn" aria-label="Submit search"><i class="fas fa-arrow-right"></i></button>
      </div>
      <div class="actions">
        <button class="icon-btn" title="Account" aria-label="Account"><i class="fa-regular fa-user"></i></button>
        <button class="icon-btn" title="Wishlist" aria-label="Wishlist"><i class="fa-regular fa-heart"></i></button>
        <button class="icon-btn" id="cartBtn" title="Cart" aria-label="Cart">
          <i class="fas fa-bag-shopping"></i>
          <span class="cart-count" id="cartCount">0</span>
        </button>
      </div>
    </div>
  </div>

  <!-- Mobile Menu -->
  <div id="mobileMenu">
    <div class="wrap">
      <ul>
        <li><a href="#"><i class="fas fa-house"></i> Home</a></li>
        <li><a href="#categories"><i class="fas fa-grid-2"></i> Categories</a></li>
        <li><a href="#shop"><i class="fas fa-fire"></i> Trending</a></li>
        <li><a href="#deals"><i class="fas fa-tag"></i> Deals</a></li>
        <li><a href="#reviews"><i class="fas fa-star"></i> Reviews</a></li>
        <li><a href="#"><i class="far fa-user"></i> Account</a></li>
        <li><a href="#"><i class="far fa-heart"></i> Wishlist</a></li>
      </ul>
    </div>
  </div>
</header>

<main>

  <!-- ===== Hero ===== -->
  <section class="hero" aria-label="Hero banner">
    <div class="hero-inner">
      <div class="hero-copy">
        <span class="badge-pill"><i class="fas fa-wand-magic-sparkles"></i> New Collection 2026</span>
        <h1>Premium essentials,<br><span class="grad">delivered with care.</span></h1>
        <p>Curated fashion, tech and lifestyle pieces — free shipping on your first order and a 30-day easy return promise.</p>
        <div class="actions-row">
          <button class="btn btn-accent" id="shopNow"><i class="fas fa-bag-shopping"></i> Shop Now</button>
          <button class="btn btn-ghost" id="exploreDeals"><i class="fas fa-clock"></i> Explore Deals</button>
        </div>
        <div class="hero-stats">
          <div class="hero-stat"><strong>12k+</strong><span>Happy customers</span></div>
          <div class="hero-stat"><strong>4.9/5</strong><span>Average rating</span></div>
          <div class="hero-stat"><strong>48h</strong><span>Free delivery</span></div>
        </div>
      </div>
      <div class="hero-visual">
        <div class="hero-product">
          <img src="https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=800&q=80" alt="Featured premium product" loading="eager">
          <div class="hp-tag">
            Editor's pick
            <span>Apple Watch Series 8</span>
          </div>
        </div>
      </div>
    </div>
  </section>

  <!-- ===== Category tiles ===== -->
  <section class="section" id="categories" style="padding-bottom:0">
    <div class="wrap">
      <div class="section-header">
        <div>
          <h2>Browse Categories</h2>
          <p>Find exactly what you're looking for</p>
        </div>
        <a href="#shop" class="view-all">All Products <i class="fas fa-arrow-right"></i></a>
      </div>
      <div class="cat-grid">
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
    </div>
  </section>

  <!-- ===== Shop ===== -->
  <section class="section shop" id="shop">
    <div class="wrap shop-layout">

      <!-- Sidebar filters -->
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
            <h2>Featured Products</h2>
            <p>Small-batch favourites, ready to ship.</p>
          </div>
        </div>

        <div class="product-grid" id="productGrid">

          <article class="product-card" data-category="audio" data-price="189" data-title="Aura Wireless Headphones">
            <div class="product-media" style="--g1:#eef2ff;--g2:#dbe4ff;--ic:#4f46e5">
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

          <article class="product-card" data-category="wearables" data-price="249" data-title="Lumen Smart Watch">
            <div class="product-media" style="--g1:#fff4e6;--g2:#ffe8cc;--ic:#f59e0b">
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

          <article class="product-card" data-category="desk" data-price="129" data-title="Nimbus Mechanical Keyboard">
            <div class="product-media" style="--g1:#e6fcf5;--g2:#c3fae8;--ic:#10b981">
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

          <article class="product-card" data-category="desk" data-price="79" data-title="Halo Adjustable Desk Lamp">
            <div class="product-media" style="--g1:#fef9db;--g2:#fef3bf;--ic:#f59e0b">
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

          <article class="product-card" data-category="audio" data-price="99" data-title="Pulse Bluetooth Speaker">
            <div class="product-media" style="--g1:#f3f0ff;--g2:#e5dbff;--ic:#7c6ff0">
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

          <article class="product-card" data-category="lifestyle" data-price="139" data-title="Vertex Running Shoes">
            <div class="product-media" style="--g1:#ffe3e3;--g2:#ffc9c9;--ic:#ef4444">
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

          <article class="product-card" data-category="desk" data-price="59" data-title="Orbit Wireless Mouse">
            <div class="product-media" style="--g1:#f1f3f5;--g2:#e9ecef;--ic:#5a5872">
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
          <i class="fas fa-truck-fast"></i>
          <div><strong>Free delivery</strong><span>On orders over $75</span></div>
        </div>
        <div class="feature-item">
          <i class="fas fa-rotate-left"></i>
          <div><strong>30-day returns</strong><span>No questions asked</span></div>
        </div>
        <div class="feature-item">
          <i class="fas fa-shield-halved"></i>
          <div><strong>Secure checkout</strong><span>256-bit encryption</span></div>
        </div>
        <div class="feature-item">
          <i class="fas fa-headset"></i>
          <div><strong>Real support</strong><span>Humans, 7 days a week</span></div>
        </div>
      </div>
    </div>
  </section>

  <!-- ===== Flash Deal ===== -->
  <section class="section" id="deals">
    <div class="wrap">
      <div class="section-header">
        <div>
          <h2>⚡ Flash Deal</h2>
          <p>Grab it before it's gone — limited stock</p>
        </div>
      </div>
      <div class="deal-wrap">
        <div class="deal-img">
          <img src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=800&q=80" alt="MacBook Air M2" loading="lazy">
        </div>
        <div class="deal-content">
          <span class="tag"><i class="fas fa-bolt"></i> Limited Offer</span>
          <h3>MacBook Air M2</h3>
          <p class="desc">Thin, light, and incredibly powerful — the M2 chip redefines performance.</p>
          <div><span class="price-big">$999 <span class="old">$1,199</span></span></div>
          <p class="stock">Only <strong>12</strong> items left — hurry!</p>
          <div class="timer-grid">
            <div class="timer-box"><div class="num" id="dealDays">0</div><div class="label">Days</div></div>
            <div class="timer-box"><div class="num" id="dealHours">00</div><div class="label">Hours</div></div>
            <div class="timer-box"><div class="num" id="dealMinutes">00</div><div class="label">Mins</div></div>
            <div class="timer-box"><div class="num" id="dealSeconds">00</div><div class="label">Secs</div></div>
          </div>
          <button class="btn btn-primary" id="buyDeal"><i class="fas fa-cart-plus"></i> Add to Cart</button>
        </div>
      </div>
    </div>
  </section>

  <!-- ===== Testimonials ===== -->
  <section class="section" id="reviews">
    <div class="wrap">
      <div class="section-header">
        <div>
          <h2>What Our Customers Say</h2>
          <p>Real reviews from real people</p>
        </div>
      </div>
      <div class="testimonials-scroll" id="testimonialsList"></div>
    </div>
  </section>

  <!-- ===== Newsletter ===== -->
  <section class="section">
    <div class="wrap">
      <div class="newsletter-wrap">
        <div>
          <h3>Get 10% off your first order</h3>
          <p>Join for early access to new arrivals, restocks and members-only pricing.</p>
        </div>
        <form id="newsletterForm">
          <input type="email" id="newsletterEmail" placeholder="you@example.com" aria-label="Email address" required>
          <button type="submit">Subscribe</button>
          <div id="newsletterMsg"></div>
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
        <a class="brand" href="#">
          <span class="brand-logo"><i class="fas fa-bag-shopping"></i></span>
          <span>AB <span class="accent">Shoppy</span></span>
        </a>
        <p>Thoughtfully designed everyday products, made to last and priced fairly.</p>
        <div class="socials">
          <a href="#" aria-label="Facebook"><i class="fab fa-facebook-f"></i></a>
          <a href="#" aria-label="X"><i class="fab fa-x-twitter"></i></a>
          <a href="#" aria-label="Instagram"><i class="fab fa-instagram"></i></a>
          <a href="#" aria-label="YouTube"><i class="fab fa-youtube"></i></a>
        </div>
      </div>
      <div class="footer-col">
        <h5>Shop</h5>
        <ul>
          <li><a href="#shop">All products</a></li>
          <li><a href="#">New arrivals</a></li>
          <li><a href="#">Best sellers</a></li>
          <li><a href="#">Gift cards</a></li>
        </ul>
      </div>
      <div class="footer-col">
        <h5>Support</h5>
        <ul>
          <li><a href="#">Shipping &amp; delivery</a></li>
          <li><a href="#">Returns</a></li>
          <li><a href="#">Track your order</a></li>
          <li><a href="#">Contact us</a></li>
        </ul>
      </div>
      <div class="footer-col">
        <h5>Legal</h5>
        <ul>
          <li><a href="#">Privacy policy</a></li>
          <li><a href="#">Terms of service</a></li>
          <li><a href="#">Cookies</a></li>
        </ul>
      </div>
    </div>
    <div class="footer-bottom">
      &copy; <span id="year"></span> AB Shoppy. All rights reserved.
    </div>
  </div>
</footer>

<!-- ===== Toast ===== -->
<div class="toast" id="toast" role="status" aria-live="polite">
  <i class="fa-solid fa-circle-check"></i>
  <span>Added to cart</span>
</div>

<script>
/* ---------- Toast ---------- */
const toast = document.getElementById('toast');
const toastText = toast.querySelector('span');
let toastTimer;
function showToast(msg){
  toastText.textContent = msg;
  toast.classList.add('show');
  clearTimeout(toastTimer);
  toastTimer = setTimeout(() => toast.classList.remove('show'), 2200);
}

/* ---------- Cart ---------- */
let cart = 0;
const cartCount = document.getElementById('cartCount');
function bumpCart(){
  cart++;
  cartCount.textContent = cart;
  cartCount.classList.add('pop');
  setTimeout(() => cartCount.classList.remove('pop'), 260);
}

document.querySelectorAll('.add-btn').forEach(btn => {
  btn.addEventListener('click', () => {
    bumpCart();
    const orig = btn.innerHTML;
    btn.innerHTML = '<i class="fas fa-check"></i> Added';
    btn.classList.add('added');
    setTimeout(() => { btn.innerHTML = orig; btn.classList.remove('added'); }, 1400);
    showToast(btn.dataset.name + ' added to cart');
  });
});

/* ---------- Wishlist ---------- */
document.querySelectorAll('.wish-btn').forEach(btn => {
  btn.addEventListener('click', e => {
    e.stopPropagation();
    btn.classList.toggle('is-on');
    const on = btn.classList.contains('is-on');
    btn.innerHTML = `<i class="fa-${on ? 'solid' : 'regular'} fa-heart"></i>`;
    showToast(on ? 'Saved to wishlist' : 'Removed from wishlist');
  });
});

/* ---------- Product filtering + sorting ---------- */
const grid = document.getElementById('productGrid');
const cards = Array.from(grid.querySelectorAll('.product-card'));
const originalOrder = [...cards];
const emptyState = document.getElementById('emptyState');
const headerSearch = document.getElementById('headerSearch');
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
  if (value === 'price-low') sorted.sort((a,b) => Number(a.dataset.price) - Number(b.dataset.price));
  else if (value === 'price-high') sorted.sort((a,b) => Number(b.dataset.price) - Number(a.dataset.price));
  sorted.forEach(card => grid.appendChild(card));
}

headerSearch.addEventListener('input', e => {
  searchTerm = e.target.value.trim().toLowerCase();
  applyFilters();
});
document.getElementById('searchBtn').addEventListener('click', () => {
  searchTerm = headerSearch.value.trim().toLowerCase();
  applyFilters();
  document.getElementById('shop').scrollIntoView({ behavior:'smooth', block:'start' });
});

document.querySelectorAll('input[name="category"]').forEach(radio => {
  radio.addEventListener('change', applyFilters);
});

document.querySelectorAll('.cat-card').forEach(btn => {
  btn.addEventListener('click', () => {
    const cat = btn.dataset.category;
    const radio = document.querySelector(`input[name="category"][value="${cat}"]`);
    if (radio) { radio.checked = true; applyFilters(); }
    document.getElementById('shop').scrollIntoView({ behavior:'smooth', block:'start' });
  });
});

sortSelect.addEventListener('change', () => { applySort(); applyFilters(); });

clearFilters.addEventListener('click', () => {
  document.querySelector('input[name="category"][value="all"]').checked = true;
  headerSearch.value = '';
  searchTerm = '';
  sortSelect.value = 'featured';
  applySort();
  applyFilters();
  showToast('Filters cleared');
});

/* ---------- Hero CTAs ---------- */
document.getElementById('shopNow').addEventListener('click', () => {
  document.getElementById('shop').scrollIntoView({ behavior:'smooth', block:'start' });
});
document.getElementById('exploreDeals').addEventListener('click', () => {
  document.getElementById('deals').scrollIntoView({ behavior:'smooth', block:'start' });
});

/* ---------- Deal timer ---------- */
(function setupDealTimer(){
  const target = new Date(Date.now() + (24*60 + 36)*60*1000);
  function tick(){
    const diff = target - new Date();
    if (diff <= 0){
      ['dealDays','dealHours','dealMinutes','dealSeconds'].forEach(id => document.getElementById(id).textContent = '00');
      return;
    }
    document.getElementById('dealDays').textContent    = Math.floor(diff/(24*3600*1000));
    document.getElementById('dealHours').textContent   = String(Math.floor((diff%(24*3600*1000))/(3600*1000))).padStart(2,'0');
    document.getElementById('dealMinutes').textContent = String(Math.floor((diff%(3600*1000))/(60*1000))).padStart(2,'0');
    document.getElementById('dealSeconds').textContent = String(Math.floor((diff%(60*1000))/1000)).padStart(2,'0');
  }
  tick();
  setInterval(tick, 1000);
})();

document.getElementById('buyDeal').addEventListener('click', function(){
  bumpCart();
  const orig = this.innerHTML;
  this.innerHTML = '<i class="fas fa-check"></i> Added!';
  this.style.background = 'var(--success)';
  setTimeout(() => { this.innerHTML = orig; this.style.background = ''; }, 1500);
});

/* ---------- Testimonials ---------- */
const TESTIMONIALS = [
  { name:'Ava Martin', role:'Verified Buyer',
    avatar:'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=80&q=80',
    text:'Fast shipping and excellent support. The product exceeded my expectations!', stars:5 },
  { name:'Michael Lee', role:'Frequent Shopper',
    avatar:'https://images.unsplash.com/photo-1546456073-6712f79251bb?auto=format&fit=crop&w=80&q=80',
    text:'Great selection and smooth checkout. Will definitely shop again.', stars:4 },
  { name:'Sophia Chen', role:'Designer',
    avatar:'https://images.unsplash.com/photo-1494790108378-be9c29b29330?auto=format&fit=crop&w=80&q=80',
    text:'Love the quality and the packaging. Everything arrived in perfect condition.', stars:5 },
  { name:'James Wilson', role:'Tech Enthusiast',
    avatar:'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=80&q=80',
    text:'Amazing prices on electronics. The M2 MacBook deal was unbeatable.', stars:5 }
];

const testimonialsList = document.getElementById('testimonialsList');
TESTIMONIALS.forEach(t => {
  const stars = '★'.repeat(t.stars) + '☆'.repeat(5 - t.stars);
  const el = document.createElement('div');
  el.className = 'testimonial-card';
  el.innerHTML = `
    <div class="stars">${stars}</div>
    <blockquote>“${t.text}”</blockquote>
    <div class="author">
      <img class="avatar" src="${t.avatar}" alt="${t.name}" loading="lazy">
      <div>
        <div class="name">${t.name}</div>
        <div class="role">${t.role}</div>
      </div>
    </div>
  `;
  testimonialsList.appendChild(el);
});

/* ---------- Newsletter ---------- */
document.getElementById('newsletterForm').addEventListener('submit', e => {
  e.preventDefault();
  const input = document.getElementById('newsletterEmail');
  const msg = document.getElementById('newsletterMsg');
  const email = input.value.trim();
  if (!email || !email.includes('@')){
    msg.textContent = 'Please enter a valid email address.';
    msg.style.color = '#fecaca';
    msg.style.display = 'block';
    return;
  }
  msg.textContent = '🎉 Thanks for subscribing!';
  msg.style.color = '#a7f3d0';
  msg.style.display = 'block';
  input.value = '';
  setTimeout(() => { msg.style.display = 'none'; }, 3500);
});

/* ---------- Mobile menu ---------- */
const mobileToggle = document.getElementById('mobileToggle');
const mobileMenu = document.getElementById('mobileMenu');
mobileToggle.addEventListener('click', () => {
  const open = mobileMenu.style.display === 'block';
  mobileMenu.style.display = open ? 'none' : 'block';
  mobileToggle.innerHTML = open ? '<i class="fas fa-bars"></i>' : '<i class="fas fa-xmark"></i>';
});
mobileMenu.querySelectorAll('a').forEach(link => {
  link.addEventListener('click', () => {
    mobileMenu.style.display = 'none';
    mobileToggle.innerHTML = '<i class="fas fa-bars"></i>';
  });
});
window.addEventListener('resize', () => {
  if (window.innerWidth > 900){
    mobileMenu.style.display = 'none';
    mobileToggle.innerHTML = '<i class="fas fa-bars"></i>';
  }
});

/* ---------- Cart click ---------- */
document.getElementById('cartBtn').addEventListener('click', () => {
  alert(`🛒 Your cart has ${cart} item${cart !== 1 ? 's' : ''}.`);
});

/* ---------- Init ---------- */
document.getElementById('year').textContent = new Date().getFullYear();
applySort();
applyFilters();
</script>

</body>
</html>