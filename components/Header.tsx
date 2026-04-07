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
