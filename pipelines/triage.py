import pyodbc
import json
from openai import OpenAI

# 1. Connect to your local SQL Server
# Note: Replace 'YOUR_PC_NAME\\SQLEXPRESS' with the server name you used in SSMS
conn = pyodbc.connect(
    'DRIVER={ODBC Driver 17 for SQL Server};'
    'SERVER=localhost\\SQLEXPRESS;'
    'DATABASE=WilliamsPropertyOps;'
    'Trusted_Connection=yes;'
)
cursor = conn.cursor()

# 2. Simulate an incoming tenant text message
tenant_message = "Hey, this is room 203. The toilet is overflowing completely and flooding the bathroom floor. Please help."

# 3. Initialize the AI Client (Using OpenAI format as an industry standard)
client = OpenAI(api_key="YOUR_AI_API_KEY")
# Prompt engineering to force the AI to return structured JSON
system_prompt = """
You are an operations assistant for an apartment building. Analyze the tenant message.
You must respond with a raw JSON object containing exactly these keys:
"unit": (string or null),
"severity": (must be exactly 'Emergency', 'Urgent', or 'Routine'),
"action": (brief, professional next-step instruction)
"""

print("Sending message to AI for processing...")
response = client.chat.completions.create(
    model="gpt-4o-mini",
    response_format={ "type": "json_object" }, # Enforces strict JSON output
    messages=[
        {"role": "system", "content": system_prompt},
        {"role": "user", "content": tenant_message}
    ]
)

# Parse the AI response
ai_data = json.loads(response.choices[0].message.content)
print(f"✅ AI Analysis Complete: {ai_data}")

# 4. Programmatically insert the AI insights into your local database
sql_query = """
INSERT INTO MaintenanceTickets (UnitNumber, IssueDescription, Severity, SuggestedAction)
VALUES (?, ?, ?, ?)
"""

cursor.execute(sql_query, ai_data['unit'], tenant_message, ai_data['severity'], ai_data['action'])
conn.commit()
print("🗄️ Database updated successfully with AI data!")

# Close connections
cursor.close()
conn.close()
