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
