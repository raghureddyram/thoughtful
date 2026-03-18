import React, { useState, useEffect, useCallback } from "react";
import "./App.css";

const API_BASE = "/api/v1";

function App() {
  const [form, setForm] = useState({ width: "", height: "", length: "", mass: "" });
  const [result, setResult] = useState(null);
  const [error, setError] = useState(null);
  const [packages, setPackages] = useState([]);

  const fetchPackages = useCallback(async () => {
    try {
      const res = await fetch(`${API_BASE}/packages`);
      const data = await res.json();
      setPackages(data);
    } catch {
      console.error("Failed to fetch packages");
    }
  }, []);

  useEffect(() => {
    fetchPackages();
  }, [fetchPackages]);

  const handleChange = (e) => {
    setForm({ ...form, [e.target.name]: e.target.value });
  };

  const handleSort = async (e) => {
    e.preventDefault();
    setError(null);
    setResult(null);

    try {
      const res = await fetch(`${API_BASE}/sort`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          width: parseFloat(form.width),
          height: parseFloat(form.height),
          length: parseFloat(form.length),
          mass: parseFloat(form.mass),
        }),
      });
      const data = await res.json();
      setResult(data.stack);
    } catch {
      setError("Failed to sort package. Is the backend running?");
    }
  };

  const handleSortAndSave = async (e) => {
    e.preventDefault();
    setError(null);
    setResult(null);

    try {
      const res = await fetch(`${API_BASE}/packages`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          package: {
            width: parseFloat(form.width),
            height: parseFloat(form.height),
            length: parseFloat(form.length),
            mass: parseFloat(form.mass),
          },
        }),
      });
      const data = await res.json();

      if (res.ok) {
        setResult(data.stack);
        setForm({ width: "", height: "", length: "", mass: "" });
        fetchPackages();
      } else {
        setError(data.errors.join(", "));
      }
    } catch {
      setError("Failed to save package. Is the backend running?");
    }
  };

  return (
    <div className="app">
      <h1>📦 Package Sorter</h1>

      <div className="sort-form">
        <h2>Sort a Package</h2>
        <form onSubmit={handleSortAndSave}>
          <div className="form-row">
            <div className="form-group">
              <label>Width (cm)</label>
              <input type="number" name="width" value={form.width} onChange={handleChange} step="any" min="0" required />
            </div>
            <div className="form-group">
              <label>Height (cm)</label>
              <input type="number" name="height" value={form.height} onChange={handleChange} step="any" min="0" required />
            </div>
            <div className="form-group">
              <label>Length (cm)</label>
              <input type="number" name="length" value={form.length} onChange={handleChange} step="any" min="0" required />
            </div>
            <div className="form-group">
              <label>Mass (kg)</label>
              <input type="number" name="mass" value={form.mass} onChange={handleChange} step="any" min="0" required />
            </div>
          </div>
          <div className="buttons">
            <button type="button" className="btn btn-secondary" onClick={handleSort}>Sort Only</button>
            <button type="submit" className="btn btn-primary">Sort &amp; Save</button>
          </div>
        </form>

        {result && <div className={`result ${result}`}>Stack: {result}</div>}
        {error && <div className="error">{error}</div>}
      </div>

      <div className="packages-list">
        <h2>Saved Packages</h2>
        {packages.length === 0 ? (
          <p className="empty">No packages yet. Sort &amp; save one above!</p>
        ) : (
          <table>
            <thead>
              <tr>
                <th>Width</th>
                <th>Height</th>
                <th>Length</th>
                <th>Mass</th>
                <th>Stack</th>
              </tr>
            </thead>
            <tbody>
              {packages.map((pkg) => (
                <tr key={pkg.id}>
                  <td>{pkg.width} cm</td>
                  <td>{pkg.height} cm</td>
                  <td>{pkg.length} cm</td>
                  <td>{pkg.mass} kg</td>
                  <td><span className={`badge ${pkg.stack}`}>{pkg.stack}</span></td>
                </tr>
              ))}
            </tbody>
          </table>
        )}
      </div>
    </div>
  );
}

export default App;
