const hosp = db.getSiblingDB("hospitalNotes");
hosp.clinical_notes.drop();

hosp.createCollection("clinical_notes", {
  validator: { $jsonSchema: {
    bsonType: "object",
    required: ["visit_id", "patient_id", "note_type", "diagnosis", "created_at"],
    properties: {
      visit_id:   { bsonType: "int", minimum: 1 },
      patient_id: { bsonType: "int", minimum: 1 },
      note_type:  { enum: ["consultation", "procedure"] },
      diagnosis:  { bsonType: "string" },
      created_at: { bsonType: "date" }
    }
  } }
});
hosp.clinical_notes.createIndex({ diagnosis: 1 });

// Shape 1: consultation
hosp.clinical_notes.insertMany([
  { visit_id: 1, patient_id: 1, note_type: "consultation", diagnosis: "Hypertension",
    created_at: new Date("2026-09-03"), symptoms: ["headache", "dizziness"],
    vitals: { bp: "150/95", pulse: 88 } },
  { visit_id: 3, patient_id: 3, note_type: "consultation", diagnosis: "Viral fever",
    created_at: new Date("2026-09-22"), symptoms: ["fever", "body ache"],
    vitals: { temp_f: 101.4 } }
]);

// Shape 2: procedure
hosp.clinical_notes.insertOne({
  visit_id: 2, patient_id: 2, note_type: "procedure", diagnosis: "Fracture",
  created_at: new Date("2026-09-10"),
  procedure: { name: "Plaster cast", limb: "left forearm", duration_min: 30 },
  imaging: [{ type: "X-ray", finding: "Radius fracture" }],
  follow_up: new Date("2026-10-08")
});

// Query by diagnosis
printjson(hosp.clinical_notes.find({ diagnosis: "Hypertension" }).toArray());

// Validation test: diagnosis is missing, so this is rejected
try {
  hosp.clinical_notes.insertOne({ visit_id: 4, patient_id: 4,
    note_type: "consultation", created_at: new Date() });
} catch (e) { print("Rejected: " + e.message); }
