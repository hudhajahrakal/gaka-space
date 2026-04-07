import './globals.css';
import Header from '@/components/Header';
import Footer from '@/components/Footer';
import Script from 'next/script';

export const metadata = {
  title: 'Gaka.space - Alternative Energy & Virtual Computing',
  description: 'Exploring the intersection of virtual computing and sustainable energy.',
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
return (
    <html lang="en">
      <body>
        <Header />
        <main>{children}</main>
        <Footer />
        <Script id="theme-script" strategy="afterInteractive">
          {`
            function toggleTheme() {
              document.body.classList.toggle('light-mode');
              const isLight = document.body.classList.contains('light-mode');
              localStorage.setItem('theme', isLight ? 'light' : 'dark');
            }
            document.addEventListener('DOMContentLoaded', () => {
              const saved = localStorage.getItem('theme');
              if (saved === 'light') document.body.classList.add('light-mode');
              const btn = document.getElementById('theme-toggle');
              if (btn) btn.addEventListener('click', toggleTheme);
            });
          `}
        </Script>
      </body>
    </html>
  );
}
