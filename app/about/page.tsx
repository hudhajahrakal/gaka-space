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
