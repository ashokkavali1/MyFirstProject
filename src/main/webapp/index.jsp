<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <title>AB Shoppy — Premium Everyday Essentials</title>

    <!-- Fonts & Icons -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Outfit:wght@500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" crossorigin="anonymous">

    <style>
        /* ========== TOKENS ========== */
        :root {
            --bg: #f7f6fb;
            --bg-alt: #f0eef8;
            --card: #ffffff;
            --ink: #1c1b2e;
            --ink-2: #5a5872;
            --ink-3: #918fa8;
            --line: #eceaf4;

            --primary: #4f46e5;
            --primary-dark: #3f37c9;
            --primary-soft: #eeecfd;
            --accent: #f59e0b;
            --accent-dark: #d97706;
            --accent-soft: #fef3d7;
            --success: #10b981;
            --danger: #ef4444;

            --radius-xl: 24px;
            --radius-lg: 18px;
            --radius-md: 12px;
            --radius-pill: 999px;

            --shadow-xs: 0 1px 2px rgba(28, 27, 46, 0.04);
            --shadow-sm: 0 2px 8px rgba(28, 27, 46, 0.06);
            --shadow-md: 0 12px 28px -12px rgba(28, 27, 46, 0.16);
            --shadow-lg: 0 24px 48px -16px rgba(79, 70, 229, 0.24);

            --t: 0.24s cubic-bezier(0.4, 0, 0.2, 1);
            --maxw: 1240px;
        }

        /* ========== RESET ========== */
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
        html { scroll-behavior: smooth; }
        body {
            font-family: 'Plus Jakarta Sans', system-ui, -apple-system, sans-serif;
            font-size: 15px;
            line-height: 1.55;
            color: var(--ink);
            background: var(--bg);
            -webkit-font-smoothing: antialiased;
        }
        a { color: inherit; text-decoration: none; }
        img { display: block; max-width: 100%; }
        button { cursor: pointer; font-family: inherit; border: 0; background: none; color: inherit; }
        input, select { font-family: inherit; }
        ul { list-style: none; }

        :focus-visible {
            outline: 2px solid var(--primary);
            outline-offset: 3px;
            border-radius: 4px;
        }

        .container {
            width: 100%;
            max-width: var(--maxw);
            margin-inline: auto;
            padding-inline: 24px;
        }

        .sr-only {
            position: absolute; width: 1px; height: 1px;
            padding: 0; margin: -1px; overflow: hidden;
            clip: rect(0,0,0,0); border: 0;
        }

        /* ========== BUTTONS ========== */
        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            padding: 12px 26px;
            font-size: 14px;
            font-weight: 600;
            border-radius: var(--radius-pill);
            transition: var(--t);
            white-space: nowrap;
            border: 2px solid transparent;
        }
        .btn-primary {
            background: var(--primary);
            color: #fff;
            box-shadow: 0 8px 20px -8px rgba(79, 70, 229, 0.55);
        }
        .btn-primary:hover {
            background: var(--primary-dark);
            transform: translateY(-2px);
            box-shadow: 0 12px 28px -8px rgba(79, 70, 229, 0.65);
        }
        .btn-accent {
            background: var(--accent);
            color: #fff;
            box-shadow: 0 8px 20px -8px rgba(245, 158, 11, 0.55);
        }
        .btn-accent:hover {
            background: var(--accent-dark);
            transform: translateY(-2px);
        }
        .btn-ghost {
            background: rgba(255, 255, 255, 0.14);
            color: #fff;
            border-color: rgba(255, 255, 255, 0.28);
            backdrop-filter: blur(6px);
        }
        .btn-ghost:hover {
            background: rgba(255, 255, 255, 0.24);
            border-color: rgba(255, 255, 255, 0.5);
            transform: translateY(-2px);
        }
        .btn-outline {
            background: #fff;
            color: var(--ink);
            border-color: var(--line);
        }
        .btn-outline:hover {
            border-color: var(--primary);
            color: var(--primary);
        }
        .btn-sm { padding: 9px 18px; font-size: 13px; }

        /* ========== HEADER ========== */
        .site-header {
            position: sticky;
            top: 0;
            z-index: 100;
            background: rgba(255, 255, 255, 0.85);
            backdrop-filter: saturate(180%) blur(16px);
            -webkit-backdrop-filter: saturate(180%) blur(16px);
            border-bottom: 1px solid var(--line);
        }
        .header-inner {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            min-height: 72px;
            padding-block: 12px;
        }

        .header-left { display: flex; align-items: center; gap: 12px; }

        .brand {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            font-family: 'Outfit', sans-serif;
            font-weight: 800;
            font-size: 22px;
            letter-spacing: -0.5px;
            color: var(--ink);
            flex-shrink: 0;
        }
        .brand-logo {
            display: grid;
            place-items: center;
            width: 40px;
            height: 40px;
            border-radius: 12px;
            background: linear-gradient(135deg, var(--primary), #7c6ff0);
            color: #fff;
            font-size: 18px;
            box-shadow: 0 6px 16px -6px rgba(79, 70, 229, 0.6);
        }
        .brand .accent { color: var(--primary); }
        .brand small {
            display: block;
            font-family: 'Plus Jakarta Sans', sans-serif;
            font-size: 10px;
            font-weight: 600;
            letter-spacing: 1.5px;
            color: var(--ink-3);
            text-transform: uppercase;
            margin-top: -2px;
        }

        nav.main-nav ul { display: flex; gap: 2px; align-items: center; }
        nav.main-nav li a {
            display: flex;
            align-items: center;
            gap: 7px;
            padding: 9px 15px;
            border-radius: var(--radius-pill);
            font-weight: 500;
            font-size: 14px;
            color: var(--ink-2);
            transition: var(--t);
        }
        nav.main-nav li a i { font-size: 13px; }
        nav.main-nav li a:hover { background: var(--bg-alt); color: var(--ink); }
        nav.main-nav li a.active {
            background: var(--primary-soft);
            color: var(--primary);
            font-weight: 600;
        }

        .search-wrap {
            display: flex;
            align-items: center;
            background: var(--bg-alt);
            border-radius: var(--radius-pill);
            padding: 0 6px 0 16px;
            border: 2px solid transparent;
            transition: var(--t);
            min-width: 220px;
        }
        .search-wrap:focus-within {
            border-color: var(--primary);
            background: #fff;
            box-shadow: 0 0 0 4px rgba(79, 70, 229, 0.10);
        }
        .search-wrap i.search-icon { color: var(--ink-3); font-size: 14px; }
        .search-wrap input {
            border: 0;
            background: transparent;
            outline: none;
            width: 100%;
            padding: 10px 10px;
            font-size: 14px;
            color: var(--ink);
        }
        .search-wrap input::placeholder { color: var(--ink-3); }
        .search-wrap button {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background: var(--primary);
            color: #fff;
            font-size: 13px;
            display: grid;
            place-items: center;
            transition: var(--t);
        }
        .search-wrap button:hover { background: var(--primary-dark); }

        .header-actions { display: flex; align-items: center; gap: 4px; flex-shrink: 0; }
        .icon-btn {
            position: relative;
            width: 42px;
            height: 42px;
            display: grid;
            place-items: center;
            border-radius: 50%;
            font-size: 17px;
            color: var(--ink-2);
            transition: var(--t);
        }
        .icon-btn:hover { background: var(--bg-alt); color: var(--primary); }
        .cart-count {
            position: absolute;
            top: 2px;
            right: 2px;
            background: var(--accent);
            color: #fff;
            font-size: 10px;
            font-weight: 700;
            min-width: 18px;
            height: 18px;
            padding: 0 5px;
            border-radius: var(--radius-pill);
            display: grid;
            place-items: center;
            border: 2px solid #fff;
        }

        .mobile-toggle {
            display: none;
            width: 42px;
            height: 42px;
            border-radius: 12px;
            background: var(--bg-alt);
            font-size: 18px;
            color: var(--ink);
            transition: var(--t);
        }
        .mobile-toggle:hover { background: var(--primary-soft); color: var(--primary); }

        #mobileMenu {
            display: none;
            background: #fff;
            border-top: 1px solid var(--line);
            padding: 12px 0 18px;
        }
        #mobileMenu ul { display: flex; flex-direction: column; gap: 4px; }
        #mobileMenu ul li a {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px 16px;
            border-radius: var(--radius-md);
            font-weight: 500;
            color: var(--ink);
            transition: var(--t);
        }
        #mobileMenu ul li a:hover { background: var(--bg-alt); }
        #mobileMenu ul li a i { width: 20px; color: var(--primary); }

        /* ========== HERO ========== */
        .hero {
            position: relative;
            margin: 20px 24px 0;
            border-radius: var(--radius-xl);
            overflow: hidden;
            background:
                radial-gradient(1200px 500px at 80% -20%, rgba(124, 111, 240, 0.55), transparent 60%),
                radial-gradient(900px 400px at -10% 120%, rgba(245, 158, 11, 0.28), transparent 55%),
                linear-gradient(135deg, #1e1b4b 0%, #312e81 55%, #4f46e5 100%);
            color: #fff;
        }
        .hero::before {
            content: '';
            position: absolute;
            inset: 0;
            background-image:
                radial-gradient(circle at 20% 30%, rgba(255,255,255,0.06) 0, transparent 2px),
                radial-gradient(circle at 70% 60%, rgba(255,255,255,0.05) 0, transparent 2px);
            background-size: 60px 60px;
            pointer-events: none;
            opacity: 0.5;
        }
        .hero-inner {
            position: relative;
            z-index: 1;
            display: grid;
            grid-template-columns: 1.1fr 0.9fr;
            gap: 40px;
            align-items: center;
            padding: 64px;
            min-height: 480px;
        }
        .hero-copy .badge-pill {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: rgba(245, 158, 11, 0.18);
            color: #fcd34d;
            padding: 6px 16px;
            border-radius: var(--radius-pill);
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 0.4px;
            text-transform: uppercase;
            margin-bottom: 22px;
            border: 1px solid rgba(245, 158, 11, 0.32);
        }
        .hero h1 {
            font-family: 'Outfit', sans-serif;
            font-size: clamp(36px, 4.5vw, 56px);
            font-weight: 800;
            line-height: 1.05;
            letter-spacing: -1.5px;
            margin-bottom: 18px;
        }
        .hero h1 .grad {
            background: linear-gradient(120deg, #fcd34d, #f59e0b);
            -webkit-background-clip: text;
            background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        .hero p {
            color: rgba(255, 255, 255, 0.78);
            font-size: 16px;
            max-width: 480px;
            line-height: 1.65;
            margin-bottom: 30px;
        }
        .hero .actions { display: flex; gap: 12px; flex-wrap: wrap; margin-bottom: 34px; }

        .hero-stats { display: flex; gap: 36px; flex-wrap: wrap; }
        .hero-stat strong {
            display: block;
            font-family: 'Outfit', sans-serif;
            font-size: 24px;
            font-weight: 700;
            letter-spacing: -0.5px;
        }
        .hero-stat span {
            font-size: 12px;
            color: rgba(255, 255, 255, 0.6);
        }

        .hero-visual {
            position: relative;
            display: flex;
            justify-content: center;
        }
        .hero-product {
            position: relative;
            width: 100%;
            max-width: 380px;
            aspect-ratio: 1 / 1.05;
            border-radius: var(--radius-xl);
            background: rgba(255, 255, 255, 0.08);
            border: 1px solid rgba(255, 255, 255, 0.16);
            backdrop-filter: blur(14px);
            overflow: hidden;
            box-shadow: 0 30px 60px -20px rgba(0, 0, 0, 0.5);
        }
        .hero-product img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        .hero-product .hp-tag {
            position: absolute;
            left: 16px;
            bottom: 16px;
            background: rgba(255, 255, 255, 0.95);
            color: var(--ink);
            padding: 10px 16px;
            border-radius: var(--radius-md);
            font-size: 12px;
            font-weight: 700;
            box-shadow: var(--shadow-md);
        }
        .hero-product .hp-tag span {
            display: block;
            font-size: 10px;
            font-weight: 600;
            color: var(--ink-2);
            margin-top: 2px;
        }

        /* ========== SECTION ========== */
        .section { padding: 56px 0; }
        .section-header {
            display: flex;
            align-items: flex-end;
            justify-content: space-between;
            gap: 16px;
            margin-bottom: 30px;
            flex-wrap: wrap;
        }
        .section-header .title-group h2 {
            font-family: 'Outfit', sans-serif;
            font-size: 28px;
            font-weight: 700;
            letter-spacing: -0.6px;
        }
        .section-header .title-group p {
            color: var(--ink-2);
            margin-top: 4px;
            font-size: 14px;
        }
        .view-all {
            font-weight: 600;
            color: var(--primary);
            display: inline-flex;
            align-items: center;
            gap: 6px;
            font-size: 14px;
            padding: 10px 18px;
            border-radius: var(--radius-pill);
            background: var(--primary-soft);
            transition: var(--t);
        }
        .view-all:hover { gap: 10px; background: #e2dffc; }

        /* ========== CATEGORIES ========== */
        .categories-grid {
            display: grid;
            grid-template-columns: repeat(6, 1fr);
            gap: 14px;
        }
        .cat-card {
            background: var(--card);
            border-radius: var(--radius-lg);
            padding: 22px 14px;
            text-align: center;
            border: 1px solid var(--line);
            transition: var(--t);
            cursor: pointer;
        }
        .cat-card:hover {
            transform: translateY(-4px);
            border-color: var(--primary);
            box-shadow: var(--shadow-md);
        }
        .cat-card .icon-wrap {
            width: 54px;
            height: 54px;
            border-radius: 16px;
            background: var(--primary-soft);
            display: grid;
            place-items: center;
            margin: 0 auto 12px;
            font-size: 22px;
            color: var(--primary);
            transition: var(--t);
        }
        .cat-card:hover .icon-wrap {
            background: var(--primary);
            color: #fff;
            transform: rotate(-6deg);
        }
        .cat-card h4 { font-size: 14px; font-weight: 700; }
        .cat-card .count {
            font-size: 12px;
            color: var(--ink-3);
            margin-top: 3px;
        }

        /* ========== PRODUCTS ========== */
        .products-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
        }
        .product-card {
            background: var(--card);
            border-radius: var(--radius-lg);
            overflow: hidden;
            border: 1px solid var(--line);
            transition: var(--t);
            display: flex;
            flex-direction: column;
        }
        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: var(--shadow-md);
            border-color: transparent;
        }
        .product-card .img-wrap {
            position: relative;
            overflow: hidden;
            background: var(--bg-alt);
            aspect-ratio: 1 / 1;
        }
        .product-card .img-wrap img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }
        .product-card:hover .img-wrap img { transform: scale(1.06); }
        .product-card .badge {
            position: absolute;
            top: 12px;
            left: 12px;
            background: var(--primary);
            color: #fff;
            padding: 5px 12px;
            border-radius: var(--radius-pill);
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 0.5px;
            text-transform: uppercase;
        }
        .product-card .badge.sale { background: var(--accent); }
        .product-card .wish-btn {
            position: absolute;
            top: 12px;
            right: 12px;
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.95);
            display: grid;
            place-items: center;
            font-size: 15px;
            color: var(--ink-2);
            transition: var(--t);
            box-shadow: var(--shadow-xs);
        }
        .product-card .wish-btn:hover {
            color: var(--danger);
            transform: scale(1.1);
        }
        .product-card .wish-btn.is-on { color: var(--danger); }

        .product-card .body {
            padding: 16px 16px 12px;
            flex: 1;
            display: flex;
            flex-direction: column;
            gap: 6px;
        }
        .product-card .body .category-tag {
            font-size: 11px;
            color: var(--primary);
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.6px;
        }
        .product-card .body h5 {
            font-size: 15px;
            font-weight: 600;
            line-height: 1.35;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }
        .product-card .body .price-row {
            display: flex;
            align-items: baseline;
            gap: 8px;
            margin-top: 2px;
        }
        .product-card .body .price {
            font-family: 'Outfit', sans-serif;
            font-weight: 700;
            font-size: 18px;
            color: var(--ink);
            letter-spacing: -0.3px;
        }
        .product-card .body .old-price {
            color: var(--ink-3);
            text-decoration: line-through;
            font-size: 13px;
        }
        .product-card .body .rating {
            display: flex;
            align-items: center;
            gap: 4px;
            font-size: 12px;
            color: var(--accent);
            font-weight: 600;
        }
        .product-card .body .rating span {
            color: var(--ink-3);
            font-weight: 500;
        }
        .product-card .footer {
            padding: 0 16px 16px;
        }
        .product-card .footer .add-btn {
            width: 100%;
            padding: 11px;
            border-radius: var(--radius-md);
            background: var(--primary-soft);
            color: var(--primary);
            font-weight: 700;
            font-size: 13px;
            transition: var(--t);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 7px;
        }
        .product-card .footer .add-btn:hover {
            background: var(--primary);
            color: #fff;
        }
        .product-card .footer .add-btn.added {
            background: var(--success);
            color: #fff;
        }

        /* ========== DEAL ========== */
        .deal-wrap {
            display: flex;
            background: var(--card);
            border-radius: var(--radius-xl);
            overflow: hidden;
            border: 1px solid var(--line);
            box-shadow: var(--shadow-sm);
        }
        .deal-wrap .deal-img {
            flex: 0 0 46%;
            min-height: 340px;
            background: var(--bg-alt);
        }
        .deal-wrap .deal-img img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        .deal-wrap .deal-content {
            flex: 1;
            padding: 44px 48px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }
        .deal-wrap .deal-content .tag {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background: var(--accent-soft);
            color: var(--accent-dark);
            padding: 6px 14px;
            border-radius: var(--radius-pill);
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.6px;
            align-self: flex-start;
            margin-bottom: 14px;
        }
        .deal-wrap .deal-content h3 {
            font-family: 'Outfit', sans-serif;
            font-size: 30px;
            font-weight: 700;
            margin-bottom: 8px;
            letter-spacing: -0.6px;
        }
        .deal-wrap .deal-content .desc {
            color: var(--ink-2);
            margin-bottom: 20px;
            line-height: 1.6;
        }
        .deal-wrap .deal-content .price-big {
            font-family: 'Outfit', sans-serif;
            font-size: 34px;
            font-weight: 800;
            color: var(--ink);
            letter-spacing: -1px;
        }
        .deal-wrap .deal-content .price-big .old {
            font-size: 18px;
            font-weight: 500;
            color: var(--ink-3);
            text-decoration: line-through;
            margin-left: 10px;
        }
        .deal-wrap .deal-content .stock {
            font-size: 14px;
            color: var(--ink-2);
            margin: 6px 0 18px;
        }
        .deal-wrap .deal-content .stock strong { color: var(--danger); }

        .timer-grid { display: flex; gap: 10px; margin-bottom: 22px; }
        .timer-box {
            background: var(--bg-alt);
            border: 1px solid var(--line);
            padding: 10px 14px;
            border-radius: var(--radius-md);
            min-width: 64px;
            text-align: center;
        }
        .timer-box .num {
            font-family: 'Outfit', sans-serif;
            font-size: 24px;
            font-weight: 700;
            line-height: 1.1;
            color: var(--ink);
        }
        .timer-box .label {
            font-size: 10px;
            color: var(--ink-3);
            text-transform: uppercase;
            letter-spacing: 0.8px;
            font-weight: 600;
            margin-top: 2px;
        }

        /* ========== TESTIMONIALS ========== */
        .testimonials-scroll {
            display: flex;
            gap: 18px;
            overflow-x: auto;
            padding: 6px 4px 18px;
            scroll-snap-type: x mandatory;
        }
        .testimonials-scroll::-webkit-scrollbar { height: 4px; }
        .testimonials-scroll::-webkit-scrollbar-thumb {
            background: var(--primary-soft);
            border-radius: var(--radius-pill);
        }
        .testimonial-card {
            flex: 0 0 340px;
            background: var(--card);
            border-radius: var(--radius-lg);
            padding: 24px;
            border: 1px solid var(--line);
            scroll-snap-align: start;
            transition: var(--t);
        }
        .testimonial-card:hover { box-shadow: var(--shadow-sm); border-color: var(--primary-soft); }
        .testimonial-card .stars {
            color: var(--accent);
            font-size: 15px;
            letter-spacing: 2px;
            margin-bottom: 12px;
        }
        .testimonial-card blockquote {
            font-size: 14px;
            line-height: 1.65;
            color: var(--ink);
            margin-bottom: 16px;
            font-style: italic;
        }
        .testimonial-card .author {
            display: flex;
            align-items: center;
            gap: 12px;
        }
        .testimonial-card .author .avatar {
            width: 44px;
            height: 44px;
            border-radius: 50%;
            object-fit: cover;
            background: var(--bg-alt);
            border: 2px solid var(--primary-soft);
        }
        .testimonial-card .author .name { font-weight: 700; font-size: 14px; }
        .testimonial-card .author .role { font-size: 12px; color: var(--ink-3); }

        /* ========== NEWSLETTER ========== */
        .newsletter-wrap {
            background:
                radial-gradient(600px 300px at 85% 0%, rgba(124, 111, 240, 0.4), transparent 60%),
                linear-gradient(135deg, #1e1b4b, #4f46e5);
            border-radius: var(--radius-xl);
            padding: 48px 56px;
            color: #fff;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 32px;
            flex-wrap: wrap;
            position: relative;
            overflow: hidden;
        }
        .newsletter-wrap .text h3 {
            font-family: 'Outfit', sans-serif;
            font-size: 26px;
            font-weight: 700;
            margin-bottom: 6px;
            letter-spacing: -0.4px;
        }
        .newsletter-wrap .text p { opacity: 0.78; font-size: 14px; }
        .newsletter-wrap form {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
            flex: 1;
            max-width: 480px;
        }
        .newsletter-wrap form input {
            flex: 1;
            min-width: 200px;
            padding: 14px 20px;
            border-radius: var(--radius-pill);
            border: 0;
            font-size: 14px;
            background: rgba(255, 255, 255, 0.12);
            color: #fff;
            outline: 2px solid transparent;
            transition: var(--t);
        }
        .newsletter-wrap form input::placeholder { color: rgba(255, 255, 255, 0.5); }
        .newsletter-wrap form input:focus {
            outline-color: var(--accent);
            background: rgba(255, 255, 255, 0.18);
        }
        .newsletter-wrap form .btn {
            background: var(--accent);
            color: #fff;
            padding: 14px 30px;
        }
        .newsletter-wrap form .btn:hover { background: var(--accent-dark); }
        #newsletterMsg {
            margin-top: 12px;
            font-size: 13px;
            width: 100%;
            display: none;
        }

        /* ========== FOOTER ========== */
        .site-footer {
            margin-top: 20px;
            padding: 52px 0 28px;
            background: var(--card);
            border-top: 1px solid var(--line);
        }
        .footer-grid {
            display: grid;
            grid-template-columns: 2fr 1fr 1fr 1fr;
            gap: 40px;
            margin-bottom: 34px;
        }
        .footer-brand p {
            color: var(--ink-2);
            font-size: 14px;
            max-width: 300px;
            line-height: 1.65;
            margin: 12px 0 16px;
        }
        .footer-brand .socials { display: flex; gap: 8px; }
        .footer-brand .socials a {
            width: 38px;
            height: 38px;
            border-radius: 12px;
            background: var(--bg-alt);
            display: grid;
            place-items: center;
            color: var(--ink-2);
            transition: var(--t);
            font-size: 14px;
        }
        .footer-brand .socials a:hover {
            background: var(--primary);
            color: #fff;
            transform: translateY(-2px);
        }
        .footer-col h5 {
            font-family: 'Outfit', sans-serif;
            font-weight: 700;
            font-size: 14px;
            margin-bottom: 14px;
            color: var(--ink);
        }
        .footer-col ul { display: flex; flex-direction: column; gap: 9px; }
        .footer-col ul li a {
            color: var(--ink-2);
            font-size: 14px;
            transition: var(--t);
        }
        .footer-col ul li a:hover { color: var(--primary); }
        .footer-bottom {
            text-align: center;
            padding-top: 22px;
            border-top: 1px solid var(--line);
            color: var(--ink-3);
            font-size: 13px;
        }

        /* ========== RESPONSIVE ========== */
        @media (max-width: 1100px) {
            .products-grid { grid-template-columns: repeat(3, 1fr); }
            .categories-grid { grid-template-columns: repeat(3, 1fr); }
            .footer-grid { grid-template-columns: 1fr 1fr; gap: 28px; }
            .hero-inner { padding: 48px 40px; }
        }

        @media (max-width: 900px) {
            .hero-inner { grid-template-columns: 1fr; padding: 44px 32px; min-height: auto; }
            .hero-visual { order: -1; }
            .hero-product { max-width: 320px; }
            nav.main-nav { display: none; }
            .mobile-toggle { display: grid; place-items: center; }
            .deal-wrap { flex-direction: column; }
            .deal-wrap .deal-img { flex: 0 0 240px; min-height: 0; }
            .deal-wrap .deal-content { padding: 28px 30px; }
            .newsletter-wrap { padding: 36px 28px; flex-direction: column; text-align: center; }
            .newsletter-wrap form { max-width: 100%; }
        }

        @media (max-width: 720px) {
            .products-grid { grid-template-columns: repeat(2, 1fr); gap: 14px; }
            .categories-grid { grid-template-columns: repeat(2, 1fr); gap: 12px; }
            .hero { margin: 12px 12px 0; border-radius: var(--radius-lg); }
            .hero h1 { font-size: 32px; letter-spacing: -0.8px; }
            .hero p { font-size: 14px; }
            .hero-stats { gap: 24px; }
            .hero-stat strong { font-size: 20px; }
            .section { padding: 40px 0; }
            .section-header .title-group h2 { font-size: 22px; }
            .deal-wrap .deal-content h3 { font-size: 24px; }
            .deal-wrap .deal-content .price-big { font-size: 28px; }
            .timer-box { min-width: 54px; padding: 8px 10px; }
            .timer-box .num { font-size: 19px; }
            .footer-grid { grid-template-columns: 1fr; gap: 22px; }
            .search-wrap { min-width: 150px; }
            .testimonial-card { flex: 0 0 280px; }
        }

        @media (max-width: 520px) {
            .container { padding-inline: 16px; }
            .header-inner { flex-wrap: wrap; }
            .search-wrap { order: 3; flex-basis: 100%; margin-top: 4px; }
            .brand { font-size: 19px; }
            .brand small { font-size: 9px; letter-spacing: 1.2px; }
            .products-grid { gap: 10px; }
            .product-card .body { padding: 12px 12px 8px; }
            .product-card .body h5 { font-size: 13px; }
            .product-card .body .price { font-size: 15px; }
            .product-card .footer { padding: 0 12px 12px; }
            .product-card .footer .add-btn { font-size: 12px; padding: 9px; }
            .cat-card { padding: 16px 10px; }
            .cat-card .icon-wrap { width: 44px; height: 44px; font-size: 18px; border-radius: 12px; }
            .cat-card h4 { font-size: 12px; }
            .cat-card .count { font-size: 11px; }
            .hero-inner { padding: 32px 22px; }
            .hero h1 { font-size: 26px; }
            .hero .actions .btn { padding: 10px 18px; font-size: 13px; }
            .newsletter-wrap { padding: 26px 20px; }
            .newsletter-wrap .text h3 { font-size: 20px; }
            .timer-box { min-width: 46px; padding: 6px 8px; }
            .timer-box .num { font-size: 16px; }
            .timer-box .label { font-size: 9px; }
        }

        @media (prefers-reduced-motion: reduce) {
            * { animation: none !important; transition: none !important; scroll-behavior: auto !important; }
        }
    </style>
</head>

<body>

    <!-- ===== HEADER ===== -->
    <header class="site-header">
        <div class="container header-inner">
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

            <nav class="main-nav" id="mainNav" aria-label="Main navigation">
                <ul>
                    <li><a href="#" class="active"><i class="fas fa-house"></i> Home</a></li>
                    <li><a href="#categories"><i class="fas fa-grid-2"></i> Categories</a></li>
                    <li><a href="#products"><i class="fas fa-fire"></i> Trending</a></li>
                    <li><a href="#deals"><i class="fas fa-tag"></i> Deals</a></li>
                    <li><a href="#testimonials"><i class="fas fa-star"></i> Reviews</a></li>
                </ul>
            </nav>

            <div style="display:flex;align-items:center;gap:10px;">
                <div class="search-wrap" role="search">
                    <i class="fas fa-magnifying-glass search-icon" aria-hidden="true"></i>
                    <input type="search" id="searchInput" placeholder="Search products…" aria-label="Search" />
                    <button id="searchBtn" aria-label="Submit search"><i class="fas fa-arrow-right"></i></button>
                </div>

                <div class="header-actions">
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
            <div class="container">
                <ul>
                    <li><a href="#"><i class="fas fa-house"></i> Home</a></li>
                    <li><a href="#categories"><i class="fas fa-grid-2"></i> Categories</a></li>
                    <li><a href="#products"><i class="fas fa-fire"></i> Trending</a></li>
                    <li><a href="#deals"><i class="fas fa-tag"></i> Deals</a></li>
                    <li><a href="#testimonials"><i class="fas fa-star"></i> Reviews</a></li>
                    <li><a href="#"><i class="far fa-user"></i> Account</a></li>
                    <li><a href="#"><i class="far fa-heart"></i> Wishlist</a></li>
                </ul>
            </div>
        </div>
    </header>

    <!-- ===== MAIN ===== -->
    <main>

        <!-- HERO -->
        <section class="hero" aria-label="Hero banner">
            <div class="hero-inner">
                <div class="hero-copy">
                    <span class="badge-pill"><i class="fas fa-wand-magic-sparkles"></i> New Collection 2026</span>
                    <h1>Premium essentials,<br><span class="grad">delivered with care.</span></h1>
                    <p>Curated fashion, tech and lifestyle pieces — free shipping on your first order and a 30-day easy return promise.</p>
                    <div class="actions">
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

        <!-- CATEGORIES -->
        <section class="section" id="categories" aria-labelledby="cat-title">
            <div class="container">
                <div class="section-header">
                    <div class="title-group">
                        <h2 id="cat-title">Browse Categories</h2>
                        <p>Find exactly what you're looking for</p>
                    </div>
                    <a href="#" class="view-all">All Categories <i class="fas fa-arrow-right"></i></a>
                </div>
                <div class="categories-grid" id="categoriesGrid" aria-live="polite"></div>
            </div>
        </section>

        <!-- PRODUCTS -->
        <section class="section" id="products" aria-labelledby="prod-title">
            <div class="container">
                <div class="section-header">
                    <div class="title-group">
                        <h2 id="prod-title">Trending Now</h2>
                        <p>What's hot — popular picks from our community</p>
                    </div>
                    <a href="#" class="view-all">View All <i class="fas fa-arrow-right"></i></a>
                </div>
                <div class="products-grid" id="productsGrid" aria-live="polite"></div>
            </div>
        </section>

        <!-- DEAL -->
        <section class="section" id="deals" aria-labelledby="deals-title">
            <div class="container">
                <div class="section-header">
                    <div class="title-group">
                        <h2 id="deals-title">⚡ Flash Deal</h2>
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
                        <div>
                            <span class="price-big">$999 <span class="old">$1,199</span></span>
                        </div>
                        <p class="stock">Only <strong>12</strong> items left — hurry!</p>
                        <div class="timer-grid" id="dealTimer">
                            <div class="timer-box">
                                <div class="num" id="dealDays">0</div>
                                <div class="label">Days</div>
                            </div>
                            <div class="timer-box">
                                <div class="num" id="dealHours">00</div>
                                <div class="label">Hours</div>
                            </div>
                            <div class="timer-box">
                                <div class="num" id="dealMinutes">00</div>
                                <div class="label">Mins</div>
                            </div>
                            <div class="timer-box">
                                <div class="num" id="dealSeconds">00</div>
                                <div class="label">Secs</div>
                            </div>
                        </div>
                        <button class="btn btn-primary" id="buyDeal"><i class="fas fa-cart-plus"></i> Add to Cart</button>
                    </div>
                </div>
            </div>
        </section>

        <!-- TESTIMONIALS -->
        <section class="section" id="testimonials" aria-labelledby="test-title">
            <div class="container">
                <div class="section-header">
                    <div class="title-group">
                        <h2 id="test-title">What Our Customers Say</h2>
                        <p>Real reviews from real people</p>
                    </div>
                </div>
                <div class="testimonials-scroll" id="testimonialsList"></div>
            </div>
        </section>

        <!-- NEWSLETTER -->
        <section class="section" aria-labelledby="news-title">
            <div class="container">
                <div class="newsletter-wrap">
                    <div class="text">
                        <h3 id="news-title">Stay in the Loop</h3>
                        <p>Get exclusive offers, early access & new arrivals</p>
                    </div>
                    <form id="newsletterForm" onsubmit="return false;">
                        <input type="email" id="newsletterEmail" placeholder="Enter your email" aria-label="Email" required />
                        <button class="btn" id="subscribeBtn"><i class="fas fa-paper-plane"></i> Subscribe</button>
                        <div id="newsletterMsg"></div>
                    </form>
                </div>
            </div>
        </section>

    </main>

    <!-- ===== FOOTER ===== -->
    <footer class="site-footer">
        <div class="container">
            <div class="footer-grid">
                <div class="footer-brand">
                    <a class="brand" href="#">
                        <span class="brand-logo"><i class="fas fa-bag-shopping"></i></span>
                        <span>AB <span class="accent">Shoppy</span></span>
                    </a>
                    <p>Modern e‑commerce demo built with care. Quality products, seamless experience.</p>
                    <div class="socials">
                        <a href="#" aria-label="Facebook"><i class="fab fa-facebook-f"></i></a>
                        <a href="#" aria-label="Twitter"><i class="fab fa-twitter"></i></a>
                        <a href="#" aria-label="Instagram"><i class="fab fa-instagram"></i></a>
                        <a href="#" aria-label="YouTube"><i class="fab fa-youtube"></i></a>
                    </div>
                </div>
                <div class="footer-col">
                    <h5>Company</h5>
                    <ul>
                        <li><a href="#">About</a></li>
                        <li><a href="#">Careers</a></li>
                        <li><a href="#">Press</a></li>
                        <li><a href="#">Blog</a></li>
                    </ul>
                </div>
                <div class="footer-col">
                    <h5>Support</h5>
                    <ul>
                        <li><a href="#">Help Center</a></li>
                        <li><a href="#">Shipping</a></li>
                        <li><a href="#">Returns</a></li>
                        <li><a href="#">Contact</a></li>
                    </ul>
                </div>
                <div class="footer-col">
                    <h5>Legal</h5>
                    <ul>
                        <li><a href="#">Privacy</a></li>
                        <li><a href="#">Terms</a></li>
                        <li><a href="#">Cookies</a></li>
                    </ul>
                </div>
            </div>
            <div class="footer-bottom">
                &copy; <span id="year"></span> AB Shoppy. All rights reserved.
            </div>
        </div>
    </footer>

    <!-- ===== SCRIPT ===== -->
    <script>
        // ============================================================
        // DATA
        // ============================================================
        const CATEGORIES = [
            { id: 'phones', name: 'Smartphones', icon: 'fa-mobile-screen', count: 24 },
            { id: 'laptops', name: 'Laptops', icon: 'fa-laptop', count: 18 },
            { id: 'clothing', name: 'Clothing', icon: 'fa-shirt', count: 42 },
            { id: 'gadgets', name: 'Gadgets', icon: 'fa-headphones', count: 31 },
            { id: 'footwear', name: 'Footwear', icon: 'fa-shoe-prints', count: 27 },
            { id: 'accessories', name: 'Accessories', icon: 'fa-watch', count: 39 }
        ];

        const PRODUCTS = [
            { id: 1, title: 'iPhone 14 Pro Max', price: 1099, oldPrice: 1199, rating: 5, reviews: 128, badge: 'New',
                img: 'https://images.unsplash.com/photo-1601784551446-20c9e07cdbdb?auto=format&fit=crop&w=600&q=80',
                category: 'Smartphones' },
            { id: 2, title: 'MacBook Pro 14"', price: 1999, rating: 4, reviews: 86, badge: '',
                img: 'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?auto=format&fit=crop&w=600&q=80',
                category: 'Laptops' },
            { id: 3, title: 'Apple Watch Series 8', price: 349, oldPrice: 399, rating: 5, reviews: 214, badge: 'Sale',
                img: 'https://images.unsplash.com/photo-1529374255404-311a2a4f1fd9?auto=format&fit=crop&w=600&q=80',
                category: 'Accessories' },
            { id: 4, title: 'Nike Air Max 270', price: 150, rating: 4, reviews: 53, badge: '',
                img: 'https://images.unsplash.com/photo-1542272604-787c3835535d?auto=format&fit=crop&w=600&q=80',
                category: 'Footwear' },
            { id: 5, title: 'Sony A7 IV Camera', price: 2499, rating: 5, reviews: 42, badge: 'New',
                img: 'https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?auto=format&fit=crop&w=600&q=80',
                category: 'Gadgets' },
            { id: 6, title: 'Chanel No. 5', price: 120, rating: 5, reviews: 189, badge: '',
                img: 'https://images.unsplash.com/photo-1585386959984-a4155224a1ad?auto=format&fit=crop&w=600&q=80',
                category: 'Accessories' },
            { id: 7, title: 'Travel Backpack', price: 79, oldPrice: 99, rating: 4, reviews: 67, badge: 'Sale',
                img: 'https://images.unsplash.com/photo-1551232864-3f0890e580d9?auto=format&fit=crop&w=600&q=80',
                category: 'Accessories' },
            { id: 8, title: 'Sony WH-1000XM5', price: 399, rating: 5, reviews: 156, badge: '',
                img: 'https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?auto=format&fit=crop&w=600&q=80',
                category: 'Gadgets' }
        ];

        const TESTIMONIALS = [
            { name: 'Ava Martin', role: 'Verified Buyer',
              avatar: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=80&q=80',
              text: 'Fast shipping and excellent support. The product exceeded my expectations!', stars: 5 },
            { name: 'Michael Lee', role: 'Frequent Shopper',
              avatar: 'https://images.unsplash.com/photo-1546456073-6712f79251bb?auto=format&fit=crop&w=80&q=80',
              text: 'Great selection and smooth checkout. Will definitely shop again.', stars: 4 },
            { name: 'Sophia Chen', role: 'Designer',
              avatar: 'https://images.unsplash.com/photo-1494790108378-be9c29b29330?auto=format&fit=crop&w=80&q=80',
              text: 'Love the quality and the packaging. Everything arrived in perfect condition.', stars: 5 },
            { name: 'James Wilson', role: 'Tech Enthusiast',
              avatar: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=80&q=80',
              text: 'Amazing prices on electronics. The M2 MacBook deal was unbeatable.', stars: 5 }
        ];

        // ============================================================
        // STATE
        // ============================================================
        let cartCount = 0;

        // ============================================================
        // DOM REFS
        // ============================================================
        const categoriesGrid  = document.getElementById('categoriesGrid');
        const productsGrid    = document.getElementById('productsGrid');
        const cartCountEl     = document.getElementById('cartCount');
        const searchInput     = document.getElementById('searchInput');
        const searchBtn       = document.getElementById('searchBtn');
        const mobileToggle    = document.getElementById('mobileToggle');
        const mobileMenu      = document.getElementById('mobileMenu');
        const newsletterForm  = document.getElementById('newsletterForm');
        const newsletterEmail = document.getElementById('newsletterEmail');
        const newsletterMsg   = document.getElementById('newsletterMsg');
        const testimonialsList= document.getElementById('testimonialsList');

        // ============================================================
        // RENDER
        // ============================================================
        function renderCategories() {
            categoriesGrid.innerHTML = '';
            CATEGORIES.forEach(cat => {
                const el = document.createElement('div');
                el.className = 'cat-card';
                el.innerHTML = `
                    <div class="icon-wrap"><i class="fas ${cat.icon}"></i></div>
                    <h4>${cat.name}</h4>
                    <div class="count">${cat.count} items</div>
                `;
                el.addEventListener('click', () => {
                    searchInput.value = cat.name;
                    filterProducts(cat.name);
                    document.getElementById('products').scrollIntoView({ behavior: 'smooth', block: 'start' });
                });
                categoriesGrid.appendChild(el);
            });
        }

        function renderProducts(list) {
            productsGrid.innerHTML = '';
            if (!list.length) {
                productsGrid.innerHTML =
                    `<p style="grid-column:1/-1;text-align:center;padding:40px;color:var(--ink-2);">No products found.</p>`;
                return;
            }
            list.forEach(p => {
                const el = document.createElement('article');
                el.className = 'product-card';
                const badgeClass = p.badge === 'Sale' ? 'sale' : '';
                const badgeHtml = p.badge ? `<span class="badge ${badgeClass}">${p.badge}</span>` : '';
                const oldPriceHtml = p.oldPrice ? `<span class="old-price">$${p.oldPrice.toLocaleString()}</span>` : '';
                const stars = '★'.repeat(Math.round(p.rating)) + '☆'.repeat(5 - Math.round(p.rating));
                el.innerHTML = `
                    <div class="img-wrap">
                        <img src="${p.img}" alt="${escapeHtml(p.title)}" loading="lazy">
                        ${badgeHtml}
                        <button class="wish-btn" aria-label="Add to wishlist"><i class="fa-regular fa-heart"></i></button>
                    </div>
                    <div class="body">
                        <div class="category-tag">${p.category}</div>
                        <h5>${escapeHtml(p.title)}</h5>
                        <div class="price-row">
                            <span class="price">$${p.price.toLocaleString()}</span>
                            ${oldPriceHtml}
                        </div>
                        <div class="rating">${stars} <span>(${p.reviews})</span></div>
                    </div>
                    <div class="footer">
                        <button class="add-btn" data-id="${p.id}"><i class="fas fa-cart-plus"></i> Add to Cart</button>
                    </div>
                `;
                productsGrid.appendChild(el);
            });

            productsGrid.querySelectorAll('.add-btn').forEach(btn => {
                btn.addEventListener('click', function(e) {
                    e.stopPropagation();
                    addToCart(Number(this.dataset.id), this);
                });
            });

            productsGrid.querySelectorAll('.wish-btn').forEach(btn => {
                btn.addEventListener('click', function(e) {
                    e.stopPropagation();
                    this.classList.toggle('is-on');
                    this.innerHTML = this.classList.contains('is-on')
                        ? '<i class="fas fa-heart"></i>'
                        : '<i class="fa-regular fa-heart"></i>';
                });
            });
        }

        function renderTestimonials() {
            testimonialsList.innerHTML = '';
            TESTIMONIALS.forEach(t => {
                const stars = '★'.repeat(t.stars) + '☆'.repeat(5 - t.stars);
                const el = document.createElement('div');
                el.className = 'testimonial-card';
                el.innerHTML = `
                    <div class="stars">${stars}</div>
                    <blockquote>“${escapeHtml(t.text)}”</blockquote>
                    <div class="author">
                        <img class="avatar" src="${t.avatar}" alt="${escapeHtml(t.name)}" loading="lazy">
                        <div>
                            <div class="name">${escapeHtml(t.name)}</div>
                            <div class="role">${escapeHtml(t.role)}</div>
                        </div>
                    </div>
                `;
                testimonialsList.appendChild(el);
            });
        }

        // ============================================================
        // UTILS
        // ============================================================
        function escapeHtml(text) {
            return String(text).replace(/[&<>"']/g, s => ({
                '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;'
            }[s]));
        }

        function updateCartCount() {
            cartCountEl.textContent = cartCount;
            cartCountEl.style.transform = 'scale(1.3)';
            setTimeout(() => cartCountEl.style.transform = 'scale(1)', 200);
        }

        function addToCart(productId, btnEl) {
            const p = PRODUCTS.find(x => x.id === productId);
            if (!p) return;
            cartCount++;
            updateCartCount();
            if (btnEl) {
                const orig = btnEl.innerHTML;
                btnEl.innerHTML = '<i class="fas fa-check"></i> Added';
                btnEl.classList.add('added');
                setTimeout(() => {
                    btnEl.innerHTML = orig;
                    btnEl.classList.remove('added');
                }, 1500);
            }
            const cartBtn = document.getElementById('cartBtn');
            cartBtn.style.color = 'var(--accent)';
            setTimeout(() => cartBtn.style.color = '', 400);
        }

        function filterProducts(query) {
            const q = String(query || '').trim().toLowerCase();
            if (!q) { renderProducts(PRODUCTS); return; }
            const filtered = PRODUCTS.filter(p =>
                p.title.toLowerCase().includes(q) || p.category.toLowerCase().includes(q)
            );
            renderProducts(filtered);
        }

        // ============================================================
        // DEAL TIMER
        // ============================================================
        (function setupDealTimer() {
            const now = new Date();
            const target = new Date(now.getTime() + (24 * 60 + 36) * 60 * 1000);
            function tick() {
                const diff = target - new Date();
                if (diff <= 0) {
                    ['dealDays','dealHours','dealMinutes','dealSeconds']
                        .forEach(id => document.getElementById(id).textContent = '00');
                    return;
                }
                const days  = Math.floor(diff / (24 * 3600 * 1000));
                const hours = Math.floor((diff % (24 * 3600 * 1000)) / (3600 * 1000));
                const mins  = Math.floor((diff % (3600 * 1000)) / (60 * 1000));
                const secs  = Math.floor((diff % (60 * 1000)) / 1000);
                document.getElementById('dealDays').textContent    = days;
                document.getElementById('dealHours').textContent   = String(hours).padStart(2, '0');
                document.getElementById('dealMinutes').textContent = String(mins).padStart(2, '0');
                document.getElementById('dealSeconds').textContent = String(secs).padStart(2, '0');
            }
            tick();
            setInterval(tick, 1000);
        })();

        // ============================================================
        // EVENTS
        // ============================================================
        searchBtn.addEventListener('click', () => filterProducts(searchInput.value));
        searchInput.addEventListener('keydown', e => {
            if (e.key === 'Enter') filterProducts(e.target.value);
        });

        mobileToggle.addEventListener('click', () => {
            const isOpen = mobileMenu.style.display === 'block';
            mobileMenu.style.display = isOpen ? 'none' : 'block';
            mobileToggle.innerHTML = isOpen ? '<i class="fas fa-bars"></i>' : '<i class="fas fa-xmark"></i>';
        });

        mobileMenu.querySelectorAll('a').forEach(link => {
            link.addEventListener('click', () => {
                mobileMenu.style.display = 'none';
                mobileToggle.innerHTML = '<i class="fas fa-bars"></i>';
            });
        });

        document.getElementById('shopNow').addEventListener('click', () => {
            document.getElementById('products').scrollIntoView({ behavior: 'smooth', block: 'start' });
        });
        document.getElementById('exploreDeals').addEventListener('click', () => {
            document.getElementById('deals').scrollIntoView({ behavior: 'smooth', block: 'start' });
        });

        document.getElementById('buyDeal').addEventListener('click', function() {
            cartCount++;
            updateCartCount();
            const orig = this.innerHTML;
            this.innerHTML = '<i class="fas fa-check"></i> Added!';
            this.style.background = 'var(--success)';
            setTimeout(() => {
                this.innerHTML = orig;
                this.style.background = '';
            }, 1600);
        });

        newsletterForm.addEventListener('submit', e => {
            e.preventDefault();
            const email = newsletterEmail.value.trim();
            if (!email || !email.includes('@')) {
                newsletterMsg.textContent = 'Please enter a valid email address.';
                newsletterMsg.style.color = '#fecaca';
                newsletterMsg.style.display = 'block';
                return;
            }
            newsletterMsg.textContent = '🎉 Thanks for subscribing!';
            newsletterMsg.style.color = '#a7f3d0';
            newsletterMsg.style.display = 'block';
            newsletterEmail.value = '';
            setTimeout(() => { newsletterMsg.style.display = 'none'; }, 3500);
        });

        document.getElementById('cartBtn').addEventListener('click', () => {
            alert(`🛒 Your cart has ${cartCount} item${cartCount !== 1 ? 's' : ''}.`);
        });

        document.getElementById('year').textContent = new Date().getFullYear();

        // ============================================================
        // INIT
        // ============================================================
        renderCategories();
        renderProducts(PRODUCTS);
        renderTestimonials();
        updateCartCount();

        window.addEventListener('resize', () => {
            if (window.innerWidth > 900) {
                mobileMenu.style.display = 'none';
                mobileToggle.innerHTML = '<i class="fas fa-bars"></i>';
            }
        });

        console.log('🚀 AB Shoppy — redesigned e‑commerce demo loaded.');
    </script>

</body>
</html>
