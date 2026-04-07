#!/bin/bash
set -e

# Gaka.space Next.js Setup Script
# Run this inside your Next.js project folder (/home/jr/gaka-space)

echo "🚀 Setting up gaka.space..."

# Ensure we're in the right directory
if [ ! -f "package.json" ]; then
  echo "❌ Error: package.json not found. Please run this from your Next.js project root."
  exit 1
fi

# Create directories
mkdir -p app/virtual app/energy app/about app/contact app/article/v1 app/article/v2 app/article/e1 app/article/e2 components public

# Write app/globals.css
cat > app/globals.css << 'CSSEOF'
:root {
  --virtual-color: #0ea5e9;
  --energy-color: #10b981;
  --bg-dark: #0f172a;
  --bg-card: #1e293b;
  --text-light: #f8fafc;
  --text-muted: #94a3b8;
  --border-color: #334155;
  --font-main: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
}

* { box-sizing: border-box; margin: 0; padding: 0; }

body {
  background-color: var(--bg-dark);
  color: var(--text-light);
  font-family: var(--font-main);
  line-height: 1.6;
  transition: background 0.3s, color 0.3s;
}

a { color: inherit; text-decoration: none; }
a:hover { text-decoration: underline; }

.container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 1rem;
}

header {
  position: sticky;
  top: 0;
  background: rgba(15, 23, 42, 0.9);
  backdrop-filter: blur(10px);
  border-bottom: 1px solid var(--border-color);
  z-index: 100;
}
header .container {
  display: flex;
  justify-content: space-between;
  align-items: center;
  height: 64px;
}
.logo {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  font-weight: 700;
  font-size: 1.25rem;
}
.logo img { height: 32px; width: auto; }

nav ul {
  display: flex;
  list-style: none;
  gap: 1.5rem;
}
nav a { font-size: 0.95rem; color: var(--text-muted); }
nav a:hover, nav a.active { color: var(--text-light); }

.theme-toggle {
  background: none;
  border: 1px solid var(--border-color);
  color: var(--text-light);
  padding: 0.25rem 0.75rem;
  border-radius: 0.375rem;
  cursor: pointer;
}

.hero {
  position: relative;
  display: flex;
  flex-direction: column;
  min-height: 60vh;
  overflow: hidden;
}
.hero-bg {
  position: absolute;
  inset: 0;
  display: flex;
}
.hero-bg::before,
.hero-bg::after {
  content: '';
  flex: 1;
}
.hero-bg::before { background: linear-gradient(135deg, var(--virtual-color), #0c4a6e); }
.hero-bg::after { background: linear-gradient(135deg, var(--energy-color), #166534); }
.hero-content {
  position: relative;
  z-index: 1;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  text-align: center;
  height: 100%;
  padding: 2rem;
  max-width: 800px;
  margin: 0 auto;
}
.hero h1 { font-size: 2.5rem; margin-bottom: 1rem; line-height: 1.2; }
.hero p { font-size: 1.125rem; color: var(--text-muted); margin-bottom: 2rem; max-width: 600px; }

.cta-button {
  display: inline-block;
  background: var(--text-light);
  color: var(--bg-dark);
  padding: 0.75rem 1.5rem;
  border-radius: 0.5rem;
  font-weight: 600;
}
.cta-button:hover { opacity: 0.9; text-decoration: none; }

section { padding: 4rem 0; }

.section-title { font-size: 1.75rem; margin-bottom: 2rem; text-align: center; }
.section-virtual .section-title { color: var(--virtual-color); }
.section-energy .section-title { color: var(--energy-color); }

.articles-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 1.5rem;
}

.article-card {
  background: var(--bg-card);
  border: 1px solid var(--border-color);
  border-radius: 0.75rem;
  overflow: hidden;
  transition: transform 0.2s, box-shadow 0.2s;
}
.article-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 10px 25px -5px rgba(0,0,0,0.3);
}
.article-image { width: 100%; height: 200px; object-fit: cover; }

.article-content { padding: 1rem; }
.article-category {
  font-size: 0.75rem;
  text-transform: uppercase;
  letter-spacing: 0.05em;
  margin-bottom: 0.5rem;
}
.category-virtual { color: var(--virtual-color); }
.category-energy { color: var(--energy-color); }

.article-title { font-size: 1.125rem; margin-bottom: 0.5rem; line-height: 1.3; }
.article-excerpt { font-size: 0.875rem; color: var(--text-muted); margin-bottom: 1rem; }
.article-link { color: var(--text-light); font-weight: 600; font-size: 0.875rem; }
.article-link:hover { text-decoration: underline; }

footer {
  border-top: 1px solid var(--border-color);
  padding: 2rem 0;
  text-align: center;
  color: var(--text-muted);
  font-size: 0.875rem;
}

.mt-4 { margin-top: 1rem; }
.mb-4 { margin-bottom: 1rem; }
.text-center { text-align: center; }

@media (max-width: 768px) {
  .hero h1 { font-size: 2rem; }
  .hero p { font-size: 1rem; }
  header .container { flex-wrap: wrap; height: auto; padding: 0.75rem 0; }
  nav ul { gap: 1rem; margin-top: 0.5rem; }
}

body.light-mode {
  --bg-dark: #f8fafc;
  --bg-card: #ffffff;
  --text-light: #0f172a;
  --text-muted: #475569;
  --border-color: #cbd5e1;
}
body.light-mode header { background: rgba(248, 250, 252, 0.9); }
CSSEOF

# Components: Header.tsx
cat > components/Header.tsx << 'TSXEOF'
'use client';
import Link from 'next/link';
import { useEffect } from 'react';

export default function Header() {
  useEffect(() => {
    const saved = localStorage.getItem('theme');
    if (saved === 'light') document.body.classList.add('light-mode');
  }, []);

  const toggleTheme = () => {
    document.body.classList.toggle('light-mode');
    const isLight = document.body.classList.contains('light-mode');
    localStorage.setItem('theme', isLight ? 'light' : 'dark');
  };

  return (
    <header>
      <div className="container">
        <Link href="/" className="logo">
          <img src="/logo.svg" alt="Gaka.space Logo" style={{ height: 32 }} />
          <span>gaka.space</span>
        </Link>
        <nav>
          <ul>
            <li><Link href="/">Home</Link></li>
            <li><Link href="/virtual">Virtual Computing</Link></li>
            <li><Link href="/energy">Energy from Nature</Link></li>
            <li><Link href="/about">About</Link></li>
            <li><Link href="/contact">Contact</Link></li>
          </ul>
        </nav>
        <button id="theme-toggle" className="theme-toggle" onClick={toggleTheme}>🌓</button>
      </div>
    </header>
  );
}
TSXEOF

# Components: Footer.tsx
cat > components/Footer.tsx << 'TSXEOF'
import Link from 'next/link';

export default function Footer() {
  return (
    <footer className="container">
      <p>© 2026 Gaka.space. Exploring the synergy of technology and nature.</p>
      <p style={{ marginTop: '1rem' }}>Contact: <Link href="/contact">Get in touch</Link></p>
    </footer>
  );
}
TSXEOF

# Layout: app/layout.tsx
cat > app/layout.tsx << 'TSXEOF'
import './globals.css';
import Header from '@/components/Header';
import Footer from '@/components/Footer';
import Script from 'next/script';

export const metadata = {
  title: 'Gaka.space - Alternative Energy & Virtual Computing',
  description: 'Exploring the intersection of virtual computing and sustainable energy.',
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
.category-virtual { color: var(--virtual-color); }
.category-energy { color: var(--energy-color); }

.article-title { font-size: 1.125rem; margin-bottom: 0.5rem; line-height: 1.3; }
.article-excerpt { font-size: 0.875rem; color: var(--text-muted); margin-bottom: 1rem; }
.article-link { color: var(--text-light); font-weight: 600; font-size: 0.875rem; }
.article-link:hover { text-decoration: underline; }

footer {
  border-top: 1px solid var(--border-color);
  padding: 2rem 0;
  text-align: center;
  color: var(--text-muted);
  font-size: 0.875rem;
}

.mt-4 { margin-top: 1rem; }
.mb-4 { margin-bottom: 1rem; }
.text-center { text-align: center; }

@media (max-width: 768px) {
  .hero h1 { font-size: 2rem; }
  .hero p { font-size: 1rem; }
  header .container { flex-wrap: wrap; height: auto; padding: 0.75rem 0; }
  nav ul { gap: 1rem; margin-top: 0.5rem; }
}

body.light-mode {
  --bg-dark: #f8fafc;
  --bg-card: #ffffff;
  --text-light: #0f172a;
  --text-muted: #475569;
  --border-color: #cbd5e1;
}
body.light-mode header { background: rgba(248, 250, 252, 0.9); }
CSSEOF

# Components: Header.tsx
cat > components/Header.tsx << 'TSXEOF'
'use client';
import Link from 'next/link';
import { useEffect } from 'react';

export default function Header() {
  useEffect(() => {
    const saved = localStorage.getItem('theme');
    if (saved === 'light') document.body.classList.add('light-mode');
  }, []);

  const toggleTheme = () => {
    document.body.classList.toggle('light-mode');
    const isLight = document.body.classList.contains('light-mode');
    localStorage.setItem('theme', isLight ? 'light' : 'dark');
  };

  return (
    <header>
      <div className="container">
        <Link href="/" className="logo">
          <img src="/logo.svg" alt="Gaka.space Logo" style={{ height: 32 }} />
          <span>gaka.space</span>
        </Link>
        <nav>
          <ul>
            <li><Link href="/">Home</Link></li>
            <li><Link href="/virtual">Virtual Computing</Link></li>
            <li><Link href="/energy">Energy from Nature</Link></li>
            <li><Link href="/about">About</Link></li>
            <li><Link href="/contact">Contact</Link></li>
          </ul>
        </nav>
        <button id="theme-toggle" className="theme-toggle" onClick={toggleTheme}>🌓</button>
      </div>
    </header>
  );
}
TSXEOF

# Components: Footer.tsx
cat > components/Footer.tsx << 'TSXEOF'
import Link from 'next/link';

export default function Footer() {
  return (
    <footer className="container">
      <p>© 2026 Gaka.space. Exploring the synergy of technology and nature.</p>
      <p style={{ marginTop: '1rem' }}>Contact: <Link href="/contact">Get in touch</Link></p>
    </footer>
  );
}
TSXEOF

# Layout: app/layout.tsx
cat > app/layout.tsx << 'TSXEOF'
import './globals.css';
import Header from '@/components/Header';
import Footer from '@/components/Footer';
import Script from 'next/script';

export const metadata = {
  title: 'Gaka.space - Alternative Energy & Virtual Computing',
  description: 'Exploring the intersection of virtual computing and sustainable energy.',
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
.category-virtual { color: var(--virtual-color); }
.category-energy { color: var(--energy-color); }

.article-title { font-size: 1.125rem; margin-bottom: 0.5rem; line-height: 1.3; }
.article-excerpt { font-size: 0.875rem; color: var(--text-muted); margin-bottom: 1rem; }
.article-link { color: var(--text-light); font-weight: 600; font-size: 0.875rem; }
.article-link:hover { text-decoration: underline; }

footer {
  border-top: 1px solid var(--border-color);
  padding: 2rem 0;
  text-align: center;
  color: var(--text-muted);
  font-size: 0.875rem;
}

.mt-4 { margin-top: 1rem; }
.mb-4 { margin-bottom: 1rem; }
.text-center { text-align: center; }

@media (max-width: 768px) {
  .hero h1 { font-size: 2rem; }
  .hero p { font-size: 1rem; }
  header .container { flex-wrap: wrap; height: auto; padding: 0.75rem 0; }
  nav ul { gap: 1rem; margin-top: 0.5rem; }
}

body.light-mode {
  --bg-dark: #f8fafc;
  --bg-card: #ffffff;
  --text-light: #0f172a;
  --text-muted: #475569;
  --border-color: #cbd5e1;
}
body.light-mode header { background: rgba(248, 250, 252, 0.9); }
CSSEOF

# Components: Header.tsx
cat > components/Header.tsx << 'TSXEOF'
'use client';
import Link from 'next/link';
import { useEffect } from 'react';

export default function Header() {
  useEffect(() => {
    const saved = localStorage.getItem('theme');
    if (saved === 'light') document.body.classList.add('light-mode');
  }, []);

  const toggleTheme = () => {
    document.body.classList.toggle('light-mode');
    const isLight = document.body.classList.contains('light-mode');
    localStorage.setItem('theme', isLight ? 'light' : 'dark');
  };

  return (
    <header>
      <div className="container">
        <Link href="/" className="logo">
          <img src="/logo.svg" alt="Gaka.space Logo" style={{ height: 32 }} />
          <span>gaka.space</span>
        </Link>
        <nav>
          <ul>
            <li><Link href="/">Home</Link></li>
            <li><Link href="/virtual">Virtual Computing</Link></li>
            <li><Link href="/energy">Energy from Nature</Link></li>
            <li><Link href="/about">About</Link></li>
            <li><Link href="/contact">Contact</Link></li>
          </ul>
        </nav>
        <button id="theme-toggle" className="theme-toggle" onClick={toggleTheme}>🌓</button>
      </div>
    </header>
  );
}
TSXEOF

# Components: Footer.tsx
cat > components/Footer.tsx << 'TSXEOF'
import Link from 'next/link';

export default function Footer() {
  return (
    <footer className="container">
      <p>© 2026 Gaka.space. Exploring the synergy of technology and nature.</p>
      <p style={{ marginTop: '1rem' }}>Contact: <Link href="/contact">Get in touch</Link></p>
    </footer>
  );
}
TSXEOF

# Layout: app/layout.tsx
cat > app/layout.tsx << 'TSXEOF'
import './globals.css';
import Header from '@/components/Header';
import Footer from '@/components/Footer';
import Script from 'next/script';

export const metadata = {
  title: 'Gaka.space - Alternative Energy & Virtual Computing',
  description: 'Exploring the intersection of virtual computing and sustainable energy.',
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
.category-virtual { color: var(--virtual-color); }
.category-energy { color: var(--energy-color); }

.article-title { font-size: 1.125rem; margin-bottom: 0.5rem; line-height: 1.3; }
.article-excerpt { font-size: 0.875rem; color: var(--text-muted); margin-bottom: 1rem; }
.article-link { color: var(--text-light); font-weight: 600; font-size: 0.875rem; }
.article-link:hover { text-decoration: underline; }

footer {
  border-top: 1px solid var(--border-color);
  padding: 2rem 0;
  text-align: center;
  color: var(--text-muted);
  font-size: 0.875rem;
}

.mt-4 { margin-top: 1rem; }
.mb-4 { margin-bottom: 1rem; }
.text-center { text-align: center; }

@media (max-width: 768px) {
  .hero h1 { font-size: 2rem; }
  .hero p { font-size: 1rem; }
  header .container { flex-wrap: wrap; height: auto; padding: 0.75rem 0; }
  nav ul { gap: 1rem; margin-top: 0.5rem; }
}

body.light-mode {
  --bg-dark: #f8fafc;
  --bg-card: #ffffff;
  --text-light: #0f172a;
  --text-muted: #475569;
  --border-color: #cbd5e1;
}
body.light-mode header { background: rgba(248, 250, 252, 0.9); }
CSSEOF

# Components: Header.tsx
cat > components/Header.tsx << 'TSXEOF'
'use client';
import Link from 'next/link';
import { useEffect } from 'react';

export default function Header() {
  useEffect(() => {
    const saved = localStorage.getItem('theme');
    if (saved === 'light') document.body.classList.add('light-mode');
  }, []);

  const toggleTheme = () => {
    document.body.classList.toggle('light-mode');
    const isLight = document.body.classList.contains('light-mode');
    localStorage.setItem('theme', isLight ? 'light' : 'dark');
  };

  return (
    <header>
      <div className="container">
        <Link href="/" className="logo">
          <img src="/logo.svg" alt="Gaka.space Logo" style={{ height: 32 }} />
          <span>gaka.space</span>
        </Link>
        <nav>
          <ul>
            <li><Link href="/">Home</Link></li>
            <li><Link href="/virtual">Virtual Computing</Link></li>
            <li><Link href="/energy">Energy from Nature</Link></li>
            <li><Link href="/about">About</Link></li>
            <li><Link href="/contact">Contact</Link></li>
          </ul>
        </nav>
        <button id="theme-toggle" className="theme-toggle" onClick={toggleTheme}>🌓</button>
      </div>
    </header>
  );
}
TSXEOF

# Components: Footer.tsx
cat > components/Footer.tsx << 'TSXEOF'
import Link from 'next/link';

export default function Footer() {
  return (
    <footer className="container">
      <p>© 2026 Gaka.space. Exploring the synergy of technology and nature.</p>
      <p style={{ marginTop: '1rem' }}>Contact: <Link href="/contact">Get in touch</Link></p>
    </footer>
  );
}
TSXEOF

# Layout: app/layout.tsx
cat > app/layout.tsx << 'TSXEOF'
import './globals.css';
import Header from '@/components/Header';
import Footer from '@/components/Footer';
import Script from 'next/script';

export const metadata = {
  title: 'Gaka.space - Alternative Energy & Virtual Computing',
  description: 'Exploring the intersection of virtual computing and sustainable energy.',
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
return
(
    <>
      <section className="hero">
        <div className="hero-bg"></div>
        <div className="hero-content">
          <h1>Where Virtual Computing Meets Sustainable Energy</h1>
          <p>Exploring the future of technology powered by renewable resources. Learn about cloud infrastructure, serverless, edge computing, solar, wind, and how they shape a greener digital world.</p>
          <Link href="/virtual" className="cta-button">Explore Virtual</Link>
          <Link href="/energy" className="cta-button" style={{ marginLeft: '1rem' }}>Explore Energy</Link>
        </div>
      </section>

      <section className="container">
        <h2 className="section-title">Featured Articles</h2>
        <div className="articles-grid">
          <article className="article-card">
            <img src="https://placehold.co/600x400?text=Virtual+Computing" alt="Virtual Computing" className="article-image" />
            <div className="article-content">
              <p className="article-category category-virtual">Virtual Computing</p>
              <h3 className="article-title"><Link href="/article/v1">What is Virtualization? Maximizing Hardware Efficiency</Link></h3>
              <p className="article-excerpt">Learn how virtualization allows multiple operating systems to run on a single physical server, improving resource utilization and reducing waste.</p>
              <Link href="/article/v1" className="article-link">Read more →</Link>
            </div>
          </article>

          <article className="article-card">
            <img src="https://placehold.co/600x400?text=Solar+Energy" alt="Solar Energy" className="article-image" />
            <div className="article-content">
              <p className="article-category category-energy">Energy from Nature</p>
              <h3 className="article-title"><Link href="/article/e1">Solar Power Basics: Converting Sunlight to Electricity</Link></h3>
              <p className="article-excerpt">Discover how photovoltaic cells work and how solar energy can power our digital infrastructure sustainably.</p>
              <Link href="/article/e1" className="article-link">Read more →</Link>
            </div>
          </article>

          <article className="article-card">
            <img src="https://placehold.co/600x400?text=Serverless" alt="Serverless" className="article-image" />
            <div className="article-content">
              <p className="article-category category-virtual">Virtual Computing</p>
              <h3 className="article-title"><Link href="/article/v2">Serverless Computing: No Servers, No Problem</Link></h3>
              <p className="article-excerpt">An introduction to Functions-as-a-Service and how it abstracts infrastructure management, potentially reducing energy consumption.</p>
              <Link href="/article/v2" className="article-link">Read more →</Link>
            </div>
          </article>

          <article className="article-card">
            <img src="https://placehold.co/600x400?text=Wind+Energy" alt="Wind Energy" className="article-image" />
            <div className="article-content">
              <p className="article-category category-energy">Energy from Nature</p>
              <h3 className="article-title"><Link href="/article/e2">Wind Energy: Harnessing the Power of Air</Link></h3>
              <p className="article-excerpt">From onshore turbines to offshore farms, wind power is a key renewable energy source for a sustainable future.</p>
              <Link href="/article/e2" className="article-link">Read more →</Link>
            </div>
          </article>
        </div>
      </section>
    </>
  );
}
TSXEOF

# Page: app/virtual/page.tsx
cat > app/virtual/page.tsx << 'TSXEOF'
import Link from 'next/link';

export default function Virtual() {
return (
    <>
      <section className="container">
        <div className="section-virtual">
          <h2 className="section-title">Virtual Computing</h2>
          <p className="mb-4 text-center">Explore how modern computing paradigms are transforming the way we build and deploy applications, and how they can contribute to a more sustainable digital ecosystem.</p>
        </div>
        <div className="articles-grid">
          <article className="article-card">
            <img src="https://placehold.co/600x400?text=Virtualization" alt="Virtualization" className="article-image" />
            <div className="article-content">
              <p className="article-category category-virtual">Virtual Computing</p>
              <h3 className="article-title"><Link href="/article/v1">What is Virtualization? Maximizing Hardware Efficiency</Link></h3>
              <p className="article-excerpt">Virtualization is the foundation of cloud computing. It allows multiple virtual machines to run on a single physical server, dramatically improving hardware utilization and reducing the need for physical infrastructure.</p>
              <Link href="/article/v1" className="article-link">Read more →</Link>
            </div>
          </article>

          <article className="article-card">
            <img src="https://placehold.co/600x400?text=Serverless" alt="Serverless" className="article-image" />
            <div className="article-content">
              <p className="article-category category-virtual">Virtual Computing</p>
              <h3 className="article-title"><Link href="/article/v2">Serverless Computing: No Servers, No Problem</Link></h3>
              <p className="article-excerpt">Serverless architectures (FaaS) let developers run code without managing servers. This model can lead to more efficient resource usage, as compute power is allocated only when code executes.</p>
              <Link href="/article/v2" className="article-link">Read more →</Link>
            </div>
          </article>
        </div>
      </section>
    </>
  );
}
TSXEOF

# Page: app/energy/page.tsx
cat > app/energy/page.tsx << 'TSXEOF'
import Link from 'next/link';

export default function Energy() {
return (
    <>
      <section className="container">
        <div className="section-energy">
          <h2 className="section-title">Energy from Nature</h2>
          <p className="mb-4 text-center">Renewable energy technologies are crucial for reducing carbon emissions. Learn about solar, wind, hydro, and how they can power our digital world sustainably.</p>
        </div>
        <div className="articles-grid">
          <article className="article-card">
            <img src="https://placehold.co/600x400?text=Solar+Power" alt="Solar Power" className="article-image" />
            <div className="article-content">
              <p className="article-category category-energy">Energy from Nature</p>
              <h3 className="article-title"><Link href="/article/e1">Solar Power Basics: Converting Sunlight to Electricity</Link></h3>
              <p className="article-excerpt">Photovoltaic (PV) technology converts sunlight directly into electricity. This article covers the basics of PV cells, panel types, efficiency, and how solar energy can be integrated into the grid, including for data centers.</p>
              <Link href="/article/e1" className="article-link">Read more →</Link>
            </div>
          </article>

          <article className="article-card">
            <img src="https://placehold.co/600x400?text=Wind+Energy" alt="Wind Energy" className="article-image" />
            <div className="article-content">
              <p className="article-category category-energy">Energy from Nature</p>
              <h3 className="article-title"><Link href="/article/e2">Wind Energy: Harnessing the Power of Air</Link></h3>
              <p className="article-excerpt">Wind turbines convert kinetic energy from wind into electrical power. We explore onshore vs offshore, capacity factors, and the role of wind in the renewable mix.</p>
              <Link href="/article/e2" className="article-link">Read more →</Link>
            </div>
          </article>
        </div>
      </section>
    </>
  );
}
TSXEOF

# Page: app/about/page.tsx
cat > app/about/page.tsx << 'TSXEOF'
import Link from 'next/link';

export default function About() {
return (
    <main className="container" style={{ padding: '2rem 1rem', maxWidth: '800px' }}>
      <h1 style={{ fontSize: '2rem', marginBottom: '1rem' }}>About Gaka.space</h1>
      <img src="https://placehold.co/800x400?text=About+Gaka.space" alt="Gaka.space concept" style={{ width: '100%', height: 'auto', borderRadius: '0.5rem', marginBottom: '2rem' }} />

      <p>Gaka.space is a digital hub dedicated to exploring the exciting intersection of <strong>virtual computing</strong> (cloud, serverless, edge) and <strong>energy from nature</strong> (solar, wind, and other renewables). We believe that technology and sustainability can, and must, go hand in hand.</p>
      <p>Our mission is to provide clear, well-researched, and accessible information about how modern computing infrastructure works and how renewable energy sources can power it responsibly. Whether you're a developer, a tech enthusiast, or simply curious about a greener future, you'll find content here to inform and inspire.</p>

      <h2 style={{ marginTop: '2rem', fontSize: '1.5rem' }}>Why These Topics?</h2>
      <p>The digital world consumes a growing amount of energy. Data centers, networks, and devices all require electricity. At the same time, the shift to renewable energy is accelerating. Understanding both sides — the technology that powers our online lives and the clean energy that can power it — is crucial for building a sustainable future.</p>

      <h2 style={{ marginTop: '2rem', fontSize: '1.5rem' }}>About the Author</h2>
      <p>Gaka.space is maintained by a passionate tech enthusiast who believes in the power of education and open knowledge. The site is a personal project aimed at making complex topics digestible.</p>
      <p>Feel free to <Link href="/contact">reach out</Link> with suggestions, questions, or just to say hello.</p>
    </main>
  );
}
TSXEOF

# Page: app/contact/page.tsx
cat > app/contact/page.tsx << 'TSXEOF'
export default function Contact() {
  return (
    <main className="container" style={{ padding: '2rem 1rem', maxWidth: '800px' }}>
      <h1 style={{ fontSize: '2rem', marginBottom: '1rem' }}>Contact</h1>
      <p style={{ marginBottom: '2rem' }}>Have questions, feedback, or collaboration ideas? Reach out!</p>
      <p>Email: <a href="mailto:hello@gaka.space">hello@gaka.space</a></p>
      <p>Alternatively, find us on social media:</p>
      <ul style={{ listStyle: 'none', padding: 0 }}>
        <li style={{ marginBottom: '0.5rem' }}><a href="#">Twitter / X</a></li>
        <li style={{ marginBottom: '0.5rem' }}><a href="#">LinkedIn</a></li>
        <li><a href="#">GitHub</a></li>
      </ul>
      <p style={{ marginTop: '2rem', fontSize: '0.875rem', color: 'var(--text-muted)' }}>All fields are optional. We'll get back to you as soon as possible.</p>
    </main>
  );
}
TSXEOF

# Articles
cat > app/article/v1/page.tsx << 'TSXEOF'
import Link from 'next/link';

export default function ArticleV1() {
return (
    <main className="container" style={{ padding: '2rem 1rem', maxWidth: '800px' }}>
      <nav className="mb-4" style={{ fontSize: '0.875rem' }}>
        <Link href="/virtual">← Back to Virtual Computing</Link>
      </nav>
      <article>
        <h1 style={{ fontSize: '2rem', marginBottom: '0.5rem' }}>What is Virtualization? Maximizing Hardware Efficiency</h1>
        <p className="article-category category-virtual">Virtual Computing</p>
        <img src="https://placehold.co/800x400?text=Virtualization" alt="Virtualization" style={{ width: '100%', height: 'auto', borderRadius: '0.5rem', margin: '1rem 0' }} />
        <p>Virtualization is a foundational technology in modern computing, especially in cloud and data center environments. At its core, virtualization allows a single physical server to host multiple isolated virtual machines (VMs), each running its own operating system and applications. This is achieved through a hypervisor — a layer of software that abstracts the underlying hardware.</p>
        <h2 style={{ marginTop: '1.5rem', fontSize: '1.5rem' }}>How It Works</h2>
        <p>The hypervisor (Type 1 runs directly on hardware; Type 2 runs on top of an OS) partitions the physical resources (CPU, memory, storage, network) and allocates them to VMs. Each VM believes it has dedicated hardware, but in reality, resources are shared and scheduled dynamically.</p>
        <h2 style={{ marginTop: '1.5rem', fontSize: '1.5rem' }}>Benefits for Efficiency</h2>
        <p>Before virtualization, servers often ran at low utilization (as low as 10-15%). By consolidating workloads, virtualization can push utilization to 60-80% or higher, meaning fewer physical servers are needed to do the same work. This directly reduces power consumption, cooling requirements, and electronic waste.</p>
        <p>Sources:</p>
        <ul>
          <li><a href="https://www.vmware.com/topics/glossary/virtualization.html" target="_blank" rel="noopener noreferrer">VMware: What is Virtualization?</a></li>
          <li><a href="https://aws.amazon.com/ec2/" target="_blank" rel="noopener noreferrer">Amazon EC2</a></li>
          <li><a href="https://www.redhat.com/en/topics/virtualization" target="_blank" rel="noopener noreferrer">Red Hat: What is Virtualization?</a></li>
        </ul>
        <p style={{ marginTop: '2rem', color: 'var(--text-muted)', fontSize: '0.875rem' }}>Last updated: April 2026</p>
      </article>
    </main>
  );
}
TSXEOF

cat > app/article/v2/page.tsx << 'TSXEOF'
import Link from 'next/link';

export default function ArticleV2() {
return (
    <main className="container" style={{ padding: '2rem 1rem', maxWidth: '800px' }}>
      <nav className="mb-4" style={{ fontSize: '0.875rem' }}>
        <Link href="/virtual">← Back to Virtual Computing</Link>
      </nav>
      <article>
        <h1 style={{ fontSize: '2rem', marginBottom: '0.5rem' }}>Serverless Computing: No Servers, No Problem</h1>
        <p className="article-category category-virtual">Virtual Computing</p>
        <img src="https://placehold.co/800x400?text=Serverless" alt="Serverless" style={{ width: '100%', height: 'auto', borderRadius: '0.5rem', margin: '1rem 0' }} />
        <p>Serverless computing, often referred to as Functions-as-a-Service (FaaS), is a cloud computing model where the cloud provider dynamically manages the allocation and provisioning of servers. Developers deploy individual functions that are triggered by events, and they pay only for the compute time consumed during execution.</p>
        <h2 style={{ marginTop: '1.5rem', fontSize: '1.5rem' }}>Why "Serverless"?</h2>
        <p>The term is a bit of a misnomer — servers are still involved — but the developer doesn't have to worry about server provisioning, scaling, or maintenance. The cloud provider handles all infrastructure concerns, automatically scaling from zero to thousands of instances in response to demand.</p>
        <h2 style={{ marginTop: '1.5rem', fontSize: '1.5rem' }}>Energy Efficiency Potential</h2>
        <p>Because compute resources are allocated on-demand and scale to zero when not in use, serverless can lead to higher overall utilization compared to always-on VMs. This fine-grained scaling could reduce the total energy footprint of cloud workloads. However, the actual environmental impact depends on the provider's energy sources and the efficiency of the underlying infrastructure.</p>
        <p>Sources:</p>
        <ul>
          <li><a href="https://aws.amazon.com/lambda/" target="_blank" rel="noopener noreferrer">AWS Lambda</a></li>
          <li><a href="https://azure.microsoft.com/en-us/services/functions/" target="_blank" rel="noopener noreferrer">Azure Functions</a></li>
          <li><a href="https://cloud.google.com/functions" target="_blank" rel="noopener noreferrer">Google Cloud Functions</a></li>
          <li><a href="https://www.cloudflare.com/products/workers/" target="_blank" rel="noopener noreferrer">Cloudflare Workers</a></li>
        </ul>
        <p style={{ marginTop: '2rem', color: 'var(--text-muted)', fontSize: '0.875rem' }}>Last updated: April 2026</p>
      </article>
    </main>
  );
}
TSXEOF

cat > app/article/e1/page.tsx << 'TSXEOF'
import Link from 'next/link';

export default function ArticleE1() {
return (
    <main className="container" style={{ padding: '2rem 1rem', maxWidth: '800px' }}>
      <nav className="mb-4" style={{ fontSize: '0.875rem' }}>
        <Link href="/energy">← Back to Energy from Nature</Link>
      </nav>
      <article>
        <h1 style={{ fontSize: '2rem', marginBottom: '0.5rem' }}>Solar Power Basics: Converting Sunlight to Electricity</h1>
        <p className="article-category category-energy">Energy from Nature</p>
        <img src="https://placehold.co/800x400?text=Solar+Panels" alt="Solar Panels" style={{ width: '100%', height: 'auto', borderRadius: '0.5rem', margin: '1rem 0' }} />
        <p>Solar photovoltaic (PV) technology is one of the fastest-growing renewable energy sources. PV cells, typically made of silicon, convert sunlight directly into electricity through the photovoltaic effect. When photons from sunlight strike the cell, they knock electrons loose, generating a flow of electric current.</p>
        <h2 style={{ marginTop: '1.5rem', fontSize: '1.5rem' }}>Types of Solar Panels</h2>
        <p>There are three main types: monocrystalline (high efficiency, expensive), polycrystalline (moderate efficiency, cheaper), and thin-film (flexible, lower efficiency). For large-scale installations, efficiency and space constraints dictate the choice.</p>
        <h2 style={{ marginTop: '1.5rem', fontSize: '1.5rem' }}>Solar for Data Centers</h2>
        <p>Tech giants like Google, Amazon, and Microsoft are investing heavily in solar power to offset the massive energy consumption of their data centers. On-site solar farms, combined with power purchase agreements (PPAs), help these companies achieve carbon neutrality.</p>
        <p>Sources:</p>
        <ul>
          <li><a href="https://www.nrel.gov/solar/" target="_blank" rel="noopener noreferrer">National Renewable Energy Laboratory (NREL) - Solar Energy</a></li>
          <li><a href="https://www.seia.org/" target="_blank" rel="noopener noreferrer">Solar Energy Industries Association (SEIA)</a></li>
          <li><a href="https://sustainability.google/" target="_blank" rel="noopener noreferrer">Google Sustainability</a></li>
          <li><a href="https://sustainability.about.amazon.com/" target="_blank" rel="noopener noreferrer">Amazon Sustainability</a></li>
        </ul>
        <p style={{ marginTop: '2rem', color: 'var(--text-muted)', fontSize: '0.875rem' }}>Last updated: April 2026</p>
      </article>
    </main>
  );
}
TSXEOF

cat > app/article/e2/page.tsx << 'TSXEOF'
import Link from 'next/link';

export default function ArticleE2() {
return (
    <main className="container" style={{ padding: '2rem 1rem', maxWidth: '800px' }}>
      <nav className="mb-4" style={{ fontSize: '0.875rem' }}>
        <Link href="/energy">← Back to Energy from Nature</Link>
      </nav>
      <article>
        <h1 style={{ fontSize: '2rem', marginBottom: '0.5rem' }}>Wind Energy: Harnessing the Power of Air</h1>
        <p className="article-category category-energy">Energy from Nature</p>
        <img src="https://placehold.co/800x400?text=Wind+Turbines" alt="Wind Turbines" style={{ width: '100%', height: 'auto', borderRadius: '0.5rem', margin: '1rem 0' }} />
        <p>Wind energy converts the kinetic energy of wind into electricity using wind turbines. Modern turbines can be on land (onshore) or in bodies of water (offshore). Wind power is one of the most cost-effective renewable energy sources and has seen rapid global growth.</p>
        <h2 style={{ marginTop: '1.5rem', fontSize: '1.5rem' }}>How Wind Turbines Work</h2>
        <p>Wind flows over the blades, creating lift that causes the rotor to spin. The rotation is transferred through a drivetrain to a generator, which produces electricity. Turbines are equipped with sensors to adjust blade pitch and yaw to optimize energy capture and survive high winds.</p>
        <h2 style={{ marginTop: '1.5rem', fontSize: '1.5rem' }}>Wind and Data Centers</h2>
        <p>Many tech companies are purchasing wind energy through PPAs to power their data centers. For example, Microsoft has committed to becoming carbon negative by 2030 and relies on wind and solar projects to meet its renewable energy goals.</p>
        <p>Sources:</p>
        <ul>
          <li><a href="https://gwec.net/" target="_blank" rel="noopener noreferrer">Global Wind Energy Council (GWEC)</a></li>
          <li><a href="https://www.nrel.gov/wind/" target="_blank" rel="noopener noreferrer">NREL - Wind Energy</a></li>
          <li><a href="https://www.microsoft.com/en-us/environment" target="_blank" rel="noopener noreferrer">Microsoft Environmental Sustainability</a></li>
          <li><a href="https://about.aws/aws-sustainability" target="_blank" rel="noopener noreferrer">AWS Sustainability</a></li>
        </ul>
        <p style={{ marginTop: '2rem', color: 'var(--text-muted)', fontSize: '0.875rem' }}>Last updated: April 2026</p>
      </article>
    </main>
  );
}
TSXEOF

# Logo
cat > public/logo.svg << 'SVGEOF'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" width="100" height="100">
  <text x="50" y="70" font-size="80" font-family="Arial, Helvetica, sans-serif" font-weight="bold" text-anchor="middle" fill="currentColor">G</text>
</svg>
SVGEOF

echo "✅ Setup complete!"
echo ""
echo "Next steps:"
echo "1. Run 'npm run dev' to start development server."
echo "2. Open http://localhost:3000 or http://192.168.1.11:3000"
echo "3. To deploy to production, consider Vercel: vercel --prod"
echo ""
echo "🎉 gaka.space is ready!"
