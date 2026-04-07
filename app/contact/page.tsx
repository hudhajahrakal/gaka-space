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
