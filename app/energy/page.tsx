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
