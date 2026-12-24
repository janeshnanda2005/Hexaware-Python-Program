const bank = db.getSiblingDB("bankActivity");
bank.activity_logs.drop();

bank.createCollection("activity_logs", {
  capped: true, size: 1048576, max: 1000,
  validator: { $jsonSchema: {
    bsonType: "object",
    required: ["customer_id", "event", "ts"],
    properties: {
      customer_id: { bsonType: "int", minimum: 1 },
      event: { enum: ["login", "logout", "transfer", "balance_check", "password_change"] },
      ts: { bsonType: "date" }
    }
  } }
});
bank.activity_logs.createIndex({ customer_id: 1, event: 1, ts: -1 });

// [customer_id, event, timestamp, device]
const rows = [
  [1,"login","2026-10-01T09:00:00Z","mobile"],      [1,"balance_check","2026-10-01T09:02:00Z","mobile"],
  [2,"login","2026-10-01T10:00:00Z","web"],         [1,"logout","2026-10-01T09:10:00Z","mobile"],
  [1,"login","2026-10-02T08:30:00Z","web"],         [2,"transfer","2026-10-01T10:05:00Z","web"],
  [3,"login","2026-10-02T11:00:00Z","mobile"],      [1,"login","2026-10-03T19:45:00Z","mobile"],
  [1,"transfer","2026-10-03T19:50:00Z","mobile"],   [2,"logout","2026-10-01T10:20:00Z","web"],
  [1,"login","2026-10-05T07:15:00Z","web"],         [3,"password_change","2026-10-02T11:05:00Z","mobile"],
  [2,"login","2026-10-06T12:00:00Z","mobile"],      [1,"login","2026-10-07T21:00:00Z","mobile"],
  [4,"login","2026-10-08T09:30:00Z","web"],         [1,"logout","2026-10-07T21:30:00Z","mobile"],
  [3,"balance_check","2026-10-09T15:00:00Z","web"], [1,"login","2026-10-10T06:50:00Z","web"],
  [4,"logout","2026-10-08T09:45:00Z","web"],        [1,"login","2026-10-12T18:20:00Z","mobile"]
];
bank.activity_logs.insertMany(rows.map(([customer_id, event, ts, device]) =>
  ({ customer_id, event, ts: new Date(ts), device })));

print("Documents: " + bank.activity_logs.countDocuments());   // 20

// Last five login events of customer 1
printjson(bank.activity_logs.find({ customer_id: 1, event: "login" })
  .sort({ ts: -1 }).limit(5).toArray());
