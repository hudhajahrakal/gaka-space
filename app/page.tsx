import Link from 'next/link';

export default function Home() {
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
