#!/usr/bin/env bash
# Creates the 75 Hard program via the API.
# Usage: TOKEN=<your_firebase_id_token> bash scripts/create_program.sh

set -e

BASE_URL="https://api.75hard.blueelephants.org/api/v1"
TOKEN="${TOKEN:?Please set TOKEN=<firebase_id_token>}"

echo "Creating program..."
PROGRAM=$(curl -sf -X POST "$BASE_URL/programs" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "75 Hard",
    "duration_days": 75,
    "penalty_mode": "exponential",
    "points_per_shield": 800,
    "max_shields_per_week": 2
  }')

PROGRAM_ID=$(echo "$PROGRAM" | python3 -c "import sys,json; print(json.load(sys.stdin)['id'])")
echo "Program created: $PROGRAM_ID"

add_task() {
  curl -sf -X POST "$BASE_URL/programs/$PROGRAM_ID/tasks" \
    -H "Authorization: Bearer $TOKEN" \
    -H "Content-Type: application/json" \
    -d "$1" > /dev/null
  echo "  + $2"
}

echo "Adding tasks..."

add_task '{
  "name": "Water",
  "category": "health",
  "type": "measurement",
  "target_value": 3,
  "target_direction": "min",
  "unit": "L",
  "frequency": "daily",
  "is_required": true,
  "completion_points": 0,
  "bonus_points": 0,
  "min_completion_pct": 1.0,
  "order": 1
}' "Water — at least 3 L (required, daily)"

add_task '{
  "name": "Workout",
  "category": "fitness",
  "type": "duration",
  "target_value": 20,
  "target_direction": "min",
  "unit": "min",
  "frequency": "daily",
  "is_required": true,
  "completion_points": 0,
  "bonus_points": 0,
  "min_completion_pct": 1.0,
  "order": 2
}' "Workout — at least 20 min (required, daily)"

add_task '{
  "name": "Study",
  "category": "personal_development",
  "type": "duration",
  "target_value": 20,
  "target_direction": "min",
  "unit": "min",
  "frequency": "daily",
  "is_required": true,
  "completion_points": 0,
  "bonus_points": 0,
  "min_completion_pct": 1.0,
  "order": 3
}' "Study — at least 20 min (required, daily)"

add_task '{
  "name": "No Sugar",
  "category": "nutrition",
  "type": "boolean",
  "frequency": "daily",
  "is_required": true,
  "completion_points": 0,
  "bonus_points": 0,
  "order": 4
}' "No Sugar (required, daily)"

add_task '{
  "name": "Alcohol Budget",
  "category": "health",
  "type": "budget",
  "total_budget": 10,
  "target_direction": "max",
  "unit": "Pint",
  "frequency": "period",
  "is_required": true,
  "completion_points": 0,
  "bonus_points": 0,
  "order": 5
}' "Alcohol Budget — at most 10 Pint (required, period)"

add_task '{
  "name": "Weight Measurement",
  "category": "mindset",
  "type": "measurement",
  "unit": "kg",
  "frequency": "daily",
  "is_required": false,
  "completion_points": 40,
  "bonus_points": 0,
  "order": 6
}' "Weight Measurement — optional, 40 pts"

add_task '{
  "name": "Skincare",
  "category": "personal_development",
  "type": "boolean",
  "frequency": "daily",
  "is_required": false,
  "completion_points": 30,
  "bonus_points": 0,
  "order": 7
}' "Skincare — optional, 30 pts"

add_task '{
  "name": "Finance Education / Research",
  "category": "finance",
  "type": "duration",
  "target_value": 20,
  "target_direction": "min",
  "unit": "min",
  "frequency": "daily",
  "is_required": false,
  "completion_points": 50,
  "bonus_points": 0,
  "min_completion_pct": 1.0,
  "order": 8
}' "Finance Education / Research — at least 20 min, optional, 50 pts"

echo ""
echo "Done! Program ID: $PROGRAM_ID"
echo "Set this in your Postman environment: program_id = $PROGRAM_ID"
