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
