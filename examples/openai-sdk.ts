import OpenAI from "openai";

const client = new OpenAI({
  baseURL: "https://api.vecroute.com/v1",
  apiKey: process.env.VECROUTE_API_KEY || "sk-vr-YOUR_API_KEY",
});

async function main() {
  const completion = await client.chat.completions.create({
    model: process.env.VECROUTE_MODEL || "deepseek-v4.1-flash-cb",
    messages: [
      { role: "system", content: "You are a concise coding assistant." },
      { role: "user", content: "Write a TypeScript helper to clamp a number between min and max." },
    ],
  });

  console.log(completion.choices[0]?.message?.content ?? "");
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});
