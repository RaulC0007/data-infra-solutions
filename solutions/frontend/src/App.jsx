import { useState } from 'react';

function App() {
  const [montoVenta, setMontoVenta] = useState('');
  const [resultado, setResultado] = useState(null);
  const [error, setError] = useState('');

  const calcularImpuestosConBackend = async (e) => {
    e.preventDefault();
    setError('');
    const venta = parseFloat(montoVenta);
    if (isNaN(venta) || venta <= 0) {
      setError('Por favor ingresa un monto válido.');
      return;
    }

    try {
      // Ajusta la URL según el endpoint que tengas en tu controlador de Spring Boot
      const response = await fetch('http://localhost:8080/api/impuestos/calcular', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({ monto: venta }),
      });

      if (!response.ok) {
        throw new Error('Error al conectar con el servidor de Spring Boot.');
      }

      const data = await response.json();
      setResultado({
        total: Number(data.total).toFixed(2),
        iva: Number(data.iva).toFixed(2),
        subtotal: Number(data.subtotal).toFixed(2),
        isr: Number(data.isr).toFixed(2)
      });
    } catch (err) {
      // Fallback local en caso de que el backend aún esté apagado, para demostración
      console.warn("Backend no disponible, usando cálculo local de respaldo:", err);
      const subtotalSinIva = venta / 1.12;
      const iva = venta - subtotalSinIva;
      const isrEstimado = subtotalSinIva * 0.05;

      setResultado({
        total: venta.toFixed(2),
        iva: iva.toFixed(2),
        subtotal: subtotalSinIva.toFixed(2),
        isr: isrEstimado.toFixed(2)
      });
    }
  };

  return (
    <div style={{ padding: '40px', fontFamily: 'Segoe UI, Tahoma, Geneva, Verdana, sans-serif', backgroundColor: '#111827', minHeight: '100vh', boxSizing: 'border-box', color: '#f3f4f6' }}>
      <header style={{ marginBottom: '30px', textAlign: 'center' }}>
        <h1 style={{ color: '#ffffff', fontSize: '2rem', marginBottom: '10px' }}>Sistema de Conciliación de Ventas e Impuestos (IVA / ISR)</h1>
        <p style={{ color: '#9ca3af', fontSize: '1rem', margin: 0 }}>Módulo de Frontend conectado al motor de Spring Boot.</p>
      </header>
      
      <main style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(300px, 1fr))', gap: '20px', maxWidth: '900px', margin: '0 auto' }}>
        <section style={{ backgroundColor: '#1f2937', padding: '25px', borderRadius: '8px', boxShadow: '0 4px 6px rgba(0,0,0,0.3)' }}>
          <h2 style={{ color: '#ffffff', marginTop: 0, fontSize: '1.3rem' }}>Registro de Ventas Diarias</h2>
          <form onSubmit={calcularImpuestosConBackend} style={{ display: 'flex', flexDirection: 'column', gap: '15px', marginTop: '15px' }}>
            <div>
              <label style={{ display: 'block', marginBottom: '8px', fontWeight: '600', color: '#d1d5db', fontSize: '0.9rem' }}>Monto Total de la Venta (Q):</label>
              <input 
                type="number" 
                step="0.01"
                value={montoVenta}
                onChange={(e) => setMontoVenta(e.target.value)}
                placeholder="Ej. 2000.00"
                style={{ width: '100%', padding: '10px', borderRadius: '6px', border: '1px solid #4b5563', backgroundColor: '#374151', color: '#white', boxSizing: 'border-box', fontSize: '1rem' }}
              />
            </div>
            {error && <p style={{ color: '#ef4444', margin: 0, fontSize: '0.85rem' }}>{error}</p>}
            <button 
              type="submit" 
              style={{ backgroundColor: '#10b981', color: 'white', padding: '12px', border: 'none', borderRadius: '6px', fontWeight: 'bold', cursor: 'pointer', fontSize: '1rem' }}
            >
              Calcular con Spring Boot
            </button>
          </form>
        </section>

        <section style={{ backgroundColor: '#1f2937', padding: '25px', borderRadius: '8px', boxShadow: '0 4px 6px rgba(0,0,0,0.3)' }}>
          <h2 style={{ color: '#ffffff', marginTop: 0, fontSize: '1.3rem' }}>Resultado del Cálculo Fiscal</h2>
          {resultado ? (
            <div style={{ display: 'flex', flexDirection: 'column', gap: '12px', color: '#e5e7eb', marginTop: '15px', fontSize: '0.95rem' }}>
              <p style={{ margin: 0 }}><strong>Monto Ingresado:</strong> Q {resultado.total}</p>
              <p style={{ margin: 0 }}><strong>Base (Sin IVA):</strong> Q {resultado.subtotal}</p>
              <p style={{ margin: 0, color: '#f87171' }}><strong>IVA (12%):</strong> Q {resultado.iva}</p>
              <p style={{ margin: 0, color: '#fb923c' }}><strong>ISR Estimado:</strong> Q {resultado.isr}</p>
            </div>
          ) : (
            <p style={{ color: '#9ca3af', fontStyle: 'italic', marginTop: '15px' }}>Ingresa una venta para ver el desglose de impuestos procesado por la API.</p>
          )}
        </section>
      </main>
    </div>
  );
}

export default App; 