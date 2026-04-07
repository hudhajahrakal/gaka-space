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
