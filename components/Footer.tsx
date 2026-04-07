import Link from 'next/link';

export default function Footer() {
  return (
    <footer className="container">
      <p>© 2026 Gaka.space. Exploring the synergy of technology and nature.</p>
      <p style={{ marginTop: '1rem' }}>Contact: <Link href="/contact">Get in touch</Link></p>
    </footer>
  );
}
