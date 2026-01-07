const express = require("express");
const sqlite3 = require("sqlite3").verbose();
const cors = require("cors");

const app = express();
app.use(cors());
app.use(express.json());

const db = new sqlite3.Database("./company_dashboard.db");

app.get("/", (req, res) => {
  res.send("Backend is running");
});

app.get("/companies", (req, res) => {
  db.all("SELECT * FROM companies", [], (err, rows) => {
    if (err) {
      res.status(500).json({ error: err.message });
    } else {
      res.json(rows);
    }
  });
});

app.get("/company/:id", (req, res) => {
  const id = req.params.id;

  const companyQuery = "SELECT * FROM companies WHERE company_id = ?";
  const skillsQuery = `
    SELECT s.skill_name
    FROM skills s
    JOIN company_skills cs ON s.skill_id = cs.skill_id
    WHERE cs.company_id = ?
  `;
  const rolesQuery = `
    SELECT role_name
    FROM job_roles
    WHERE company_id = ?
  `;

  db.get(companyQuery, [id], (err, company) => {
    if (err || !company) {
      res.status(404).json({ error: "Company not found" });
      return;
    }

    db.all(skillsQuery, [id], (err, skills) => {
      db.all(rolesQuery, [id], (err, roles) => {
        res.json({
          company,
          skills,
          roles
        });
      });
    });
  });
});

const PORT = 3000;
app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});