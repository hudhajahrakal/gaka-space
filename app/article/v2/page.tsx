import Link from 'next/link';

export default function ArticleV2() {
return (
    <main className="container" style={{ padding: '2rem 1rem', maxWidth: '800px' }}>
      <nav className="mb-4" style={{ fontSize: '0.875rem' }}>
        <Link href="/virtual">← Back to Virtual Computing</Link>
      </nav>
      <article>
        <h1 style={{ fontSize: '2rem', marginBottom: '0.5rem' }}>Serverless Computing: No Servers, No Problem</h1>
        <p className="article-category category-virtual">Virtual Computing</p>
        <img src="https://placehold.co/800x400?text=Serverless" alt="Serverless" style={{ width: '100%', height: 'auto', borderRadius: '0.5rem', margin: '1rem 0' }} />
        <p>Serverless computing, often referred to as Functions-as-a-Service (FaaS), is a cloud computing model where the cloud provider dynamically manages the allocation and provisioning of servers. Developers deploy individual functions that are triggered by events, and they pay only for the compute time consumed during execution.</p>
        <h2 style={{ marginTop: '1.5rem', fontSize: '1.5rem' }}>Why "Serverless"?</h2>
        <p>The term is a bit of a misnomer — servers are still involved — but the developer doesn't have to worry about server provisioning, scaling, or maintenance. The cloud provider handles all infrastructure concerns, automatically scaling from zero to thousands of instances in response to demand.</p>
        <h2 style={{ marginTop: '1.5rem', fontSize: '1.5rem' }}>Energy Efficiency Potential</h2>
        <p>Because compute resources are allocated on-demand and scale to zero when not in use, serverless can lead to higher overall utilization compared to always-on VMs. This fine-grained scaling could reduce the total energy footprint of cloud workloads. However, the actual environmental impact depends on the provider's energy sources and the efficiency of the underlying infrastructure.</p>
        <p>Sources:</p>
        <ul>
          <li><a href="https://aws.amazon.com/lambda/" target="_blank" rel="noopener noreferrer">AWS Lambda</a></li>
          <li><a href="https://azure.microsoft.com/en-us/services/functions/" target="_blank" rel="noopener noreferrer">Azure Functions</a></li>
          <li><a href="https://cloud.google.com/functions" target="_blank" rel="noopener noreferrer">Google Cloud Functions</a></li>
          <li><a href="https://www.cloudflare.com/products/workers/" target="_blank" rel="noopener noreferrer">Cloudflare Workers</a></li>
        </ul>
        <p style={{ marginTop: '2rem', color: 'var(--text-muted)', fontSize: '0.875rem' }}>Last updated: April 2026</p>
      </article>
    </main>
  );
}
