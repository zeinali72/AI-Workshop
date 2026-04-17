# AI Fridays — Full Session Content (Slide-by-Slide)

**7 Sessions × ~1 hour each | Friday Afternoons**
**Audience:** 5 Engineering PhD students (3 flood/water, 1 heat transfer, 1 electrical). All code. All have used AI tools.
**Format:** Instructor explains + demos → students take notes → go explore on their own.

> **Note on figures:** Where a figure from the uploaded PDFs is referenced, it is marked as `[FIGURE: description — Source]`. These will need to be manually inserted as screenshots from the original PDFs since the images cannot be programmatically extracted.

---

# ═══════════════════════════════════════════════
# SESSION 1: Foundations + Tools Setup
# ═══════════════════════════════════════════════

**Goal:** Build the mental model. After this session, every article they read about LLMs should click.
**Duration:** ~90 min (this one runs over — worth it for foundations)

---

## Slide 1.1 — Title Slide

**On slide:**
- AI FRIDAYS
- Session 1: Foundations + Tools Setup
- Date, location
- "From tokens to tools — the ground floor"

**Speaker notes:**
Welcome. This isn't a lecture series — it's Friday afternoon, we're engineers, and the goal is simple: by the end of these 7 weeks, you'll be dangerous with AI tools. Not theory-dangerous — actually-dangerous. Today we lay the foundation so everything else makes sense.

---

## Slide 1.2 — The 7-Session Roadmap

**On slide:**
| # | Session | What You'll Walk Away With |
|---|---------|---------------------------|
| 1 | **Foundations + Tools Setup** ← TODAY | Mental model of how LLMs work. Tools installed. |
| 2 | MCP + Skills | AI connected to your real tools (Drive, Gmail, Calendar) |
| 3 | Agents + A2A | Agents that chain tasks autonomously |
| 4 | AI-Assisted Coding | Copilot, Claude Code, agents writing your code |
| 5 | AI for Research & Writing | Literature review pipelines, RAG, writing workflows |
| 6 | AI in Daily Life | LinkedIn, email, calendar automation |
| 7 | Cutting Edge Keywords | A2A, Cowork, multi-agent — keywords to go explore |

**Speaker notes:**
Today is the longest session because foundations matter. Every session after this builds on what we cover today. If you understand tokens, context windows, and how models actually work, you'll be able to read any article about a new AI feature and immediately get it.

---

## Slide 1.3 — Evolution: 2022 → 2026

**On slide:**
`[FIGURE: "Community theme evolution across three capability layers" — Figure 2 from Zhou et al., 2026, p.7]`

Three layers stacked over time:
- **2022–2023: Weights** — Bigger models, better training. GPT-3 → GPT-4, scaling laws.
- **2023–2024: Context** — Prompt engineering, RAG, Chain-of-Thought. Don't change the model — change the input.
- **2025–2026: Harness** — MCP, Skills, Protocols, Agents. Don't change the input — change the environment around the model.

**Speaker notes:**
This figure is from a major survey paper published April 2026 [Zhou et al.]. It shows where the AI community's attention has been shifting. In 2022, everyone was obsessed with making models bigger — more parameters, more data. By 2023-2024, people realized you could get massive improvements just by changing how you talk to the model — prompt engineering, retrieval-augmented generation. Now in 2025-2026, the frontier has moved again: it's about the infrastructure around the model. MCP, Skills, agent protocols. The model itself might not change at all — what changes is the environment it operates in.

This is the arc of our 7 sessions. Today we cover the first two layers. Sessions 2-7 are all about that third layer.

**References:**
- Zhou, C., et al. (2026). "Externalization in LLM Agents: A Unified Review of Memory, Skills, Protocols and Harness Engineering." arXiv:2604.08224v1. Figure 2.
- Kaplan, J., et al. (2020). "Scaling laws for neural language models." arXiv:2001.08361.
- Brown, T., et al. (2020). "Language models are few-shot learners." NeurIPS 2020.

---

## Slide 1.4 — What Are Weights? What IS an LLM?

**On slide:**
**A Large Language Model is a neural network that predicts the next token.**

- **Weights** = billions of numerical parameters learned during training
- Training: read massive text corpora → adjust weights to predict the next word well
- Not a database — it doesn't "look up" answers
- It generates plausible continuations based on learned statistical patterns
- Predicting the next word well enough requires understanding grammar, facts, reasoning, code, and even humour

**Water engineering connection:**
"Your HEC-RAS configs, Python scripts, and journal papers are all text. LLMs work with all of it because it's all tokens."

**Speaker notes:**
Think of it like this: if you've read every hydrology textbook ever written, every flood report, every HEC-RAS manual, and someone starts a sentence with "The Manning's roughness coefficient for a concrete channel is typically..." — you'd have a very good guess at what comes next. That's what an LLM does, except it's read a significant portion of the internet. The "weights" are the learned statistical patterns — billions of numbers that encode what tends to follow what.

Key insight: the model doesn't store facts like a database. It has compressed patterns. This is why it can be confidently wrong — it's generating plausible text, not retrieving verified facts.

**References:**
- Brown, T., et al. (2020). "Language models are few-shot learners."
- OpenAI (2023). "GPT-4 Technical Report." arXiv:2303.08774.

---

## Slide 1.5 — Open-Source vs Closed-Source

**On slide:**
| Aspect | Closed-Source | Open-Source |
|--------|-------------|-------------|
| Examples | Claude (Anthropic), GPT-4o (OpenAI), Gemini (Google) | Llama 4 (Meta), DeepSeek-V3, Qwen 2.5, Mistral |
| Weights | Hidden | Downloadable |
| Run locally? | No — API only | Yes — if you have the hardware |
| Cost | Pay per token | Free to run (but need GPUs) |
| Customization | Limited to prompting | Full fine-tuning possible |
| Privacy | Data goes to provider | Data stays on your machine |

**Key point:** "Open-source" in AI doesn't always mean fully open. Meta releases weights but not training data. DeepSeek releases weights and training recipes.

**Speaker notes:**
For your day-to-day work, you'll mostly use closed-source models through their interfaces — Claude, ChatGPT, Gemini. They're better for most tasks because they've been trained with more compute and more carefully tuned.

But open-source matters for three reasons: (1) privacy — if you're working with sensitive data, you can run Llama locally and nothing leaves your machine, (2) cost — if you're making thousands of API calls for a research project, running your own model can be cheaper, and (3) customization — you can fine-tune open models on your specific domain data.

For this workshop, we'll focus on closed-source tools because they're what you'll use 90% of the time.

**References:**
- Meta (2025). Llama 4 Model Card. https://github.com/meta-llama/llama4
- DeepSeek-AI (2025). "DeepSeek-V3 Technical Report." arXiv:2412.19437.
- Qwen Team (2025). "Qwen2.5 Technical Report." arXiv:2412.15115.

---

## Slide 1.6 — The 2026 Model Landscape

**On slide:**
| Model | Provider | Type | Context | Strengths |
|-------|----------|------|---------|-----------|
| Claude Opus 4.6 | Anthropic | LLM | 200K | Coding, reasoning, long docs, instruction following |
| Claude Sonnet 4.6 | Anthropic | LLM | 200K | Fast, cost-efficient, great all-rounder |
| GPT-4.1 | OpenAI | LLM | 1M | Coding, long context |
| Gemini 2.5 Pro | Google | Multimodal | 1M | Multimodal, huge context, search integration |
| DeepSeek-V3 | DeepSeek | LLM (MoE) | 128K | Open-source, cost-efficient, competitive quality |
| Llama 4 Maverick | Meta | LLM (MoE) | 1M | Open-source, multilingual |
| MiniMax-M2.5 | MiniMax | LLM | 1M | Agent tasks, office files, 80.2% SWE-Bench |

**Tool: openrouter.ai** — one API key, 300+ models, 60+ providers. Pay-as-you-go.

**Speaker notes:**
Here's the landscape as of April 2026. You don't need to memorize this — it changes every few months. What matters is understanding the categories.

I want to highlight openrouter.ai — it's a meta-API. You get one API key and can access any model from any provider. If you're building something and want to try different models, this is where you go. It's OpenAI-compatible, so any code written for OpenAI works with one line change.

Discussion: Which of these have you tried? What did you use them for?

**References:**
- OpenRouter. https://openrouter.ai/ (300+ models, 60+ providers as of April 2026)
- Anthropic. Claude model family. https://docs.anthropic.com/en/docs/about-claude/models
- OpenAI. GPT-4.1 model. https://platform.openai.com/docs/models
- Google. Gemini 2.5 Pro. https://ai.google.dev/gemini-api/docs/models

---

## Slide 1.7 — Model Types: LLM, VLM, SLM, MoE

**On slide:**
- **LLM** (Large Language Model): Text in → text out. GPT-4.1, Claude Opus 4.6.
- **VLM** (Vision-Language Model): Text + images in → text out. GPT-4o, Gemini, Claude (all support vision).
- **SLM** (Small Language Model): Smaller, faster, cheaper. Phi-4, Gemma 3. Run on laptops. Good for specific tasks.
- **MoE** (Mixture of Experts): Not all parameters activate for every input. Only relevant "expert" subnetworks fire. DeepSeek-V3 (671B total, ~37B active), Llama 4 Maverick.

**Key insight:** MoE means a model can be huge (for knowledge) but fast (for inference) because only a fraction activates per token.

**Speaker notes:**
MoE is an important architectural choice you'll see mentioned a lot. Think of it like a large university department — you have 50 professors (experts), but for any given question, only 3-4 of them are the right people to ask. The router (a small neural network) figures out which experts are relevant for each input token and only sends the work to those experts.

DeepSeek-V3 has 671 billion parameters total but only activates about 37 billion per token — so it's as fast as a 37B model but has the knowledge of a 671B model. This is why it's so cost-efficient.

For your purposes: you don't need to know the architecture details. Just know that when someone says "MoE model," it means "big but efficient."

**References:**
- DeepSeek-AI (2025). "DeepSeek-V3 Technical Report." arXiv:2412.19437.
- Shazeer, N., et al. (2017). "Outrageously Large Neural Networks: The Sparsely-Gated Mixture-of-Experts Layer."
- Microsoft (2024). "Phi-4 Technical Report." arXiv:2412.08905.

---

## Slide 1.8 — Quantization (60-Second Version)

**On slide:**
**Quantization = compressing weights to use less memory**

- Full precision: FP32 (32 bits per weight) — highest quality, huge memory
- Half precision: FP16/BF16 (16 bits) — standard for training
- INT8 (8 bits) — common deployment format, minimal quality loss
- INT4 (4 bits) — aggressive compression, runs on consumer GPUs

**Example:** Llama 3 70B at FP16 = ~140 GB. At INT4 = ~35 GB. Fits on a single GPU.

**Why you care:** When someone says "I'm running a 4-bit quantized Llama locally" — this is what they mean. Quality drops a bit, size drops a lot.

**Speaker notes:**
Quantization is like JPEG compression for neural network weights. You lose a tiny bit of precision but the file gets much smaller. For most use cases, INT8 quantization has negligible quality loss. INT4 starts to show degradation on complex reasoning tasks but is fine for simpler work.

You'll encounter this if you ever try to run models locally. The key trade-off: lower bits = less memory needed = can run on cheaper hardware, but slightly worse quality.

This is a 60-second concept — don't overthink it. Just know the vocabulary.

---

## Slide 1.9 — Tokens: The Atomic Unit

**On slide:**
**Everything an LLM sees is tokens — not words, not characters.**

Examples:
- "flood" → 1 token
- "hydrograph" → 2 tokens: "hydro" + "graph"
- "Manning's roughness coefficient" → 4 tokens
- "n = 0.035" → 4 tokens
- Code: `import numpy as np` → 5 tokens
- One page of English ≈ 300-400 tokens

**Why it matters:**
- You pay per token (input + output)
- Context window is measured in tokens
- The model doesn't see "words" — it sees token IDs

**Tool:** Every chat interface shows token count. Claude.ai shows it in settings.

**Speaker notes:**
Tokens are the fundamental unit. One English word averages about 1.3 tokens. Code is often more token-dense. Non-English languages use more tokens per word.

When you see "200K context window" — that means 200,000 tokens, which is roughly 150,000 words or about 500 pages of text. Sounds huge, but as we'll see in the next slide, it fills up faster than you'd expect.

---

## Slide 1.10 — Context Windows: The Shared Budget

**On slide:**
`[FIGURE: "More tokens isn't more memory" — from Akshay Pachaar thread, page 7, bottom figure. Shows context as shared budget (system prompt + retrieved docs + chat history + output space) and the "lost in the middle" accuracy curve]`

**Context window = total space for EVERYTHING:**
- System prompt / instructions
- Retrieved documents
- Full conversation history (all previous messages + responses)
- The model's new output

**Critical:** Context accumulates. Every message you send, the platform re-sends the ENTIRE conversation history plus your new message.

**Speaker notes:**
This is the single most misunderstood thing about LLMs. I want to make sure everyone gets this.

When you send a message in Claude, the platform takes your entire conversation — every message you've sent, every response the model gave, every file you uploaded — concatenates it all into one blob, and sends the whole thing to the model. The model processes it, generates a response, and then completely forgets everything. It's stateless.

Then when you send your next message, the same thing happens: entire history + new message → model → response → forget.

So if you uploaded 20 pages at the start, those 20 pages are being re-sent with every single message. By message 15, you might be at 40K+ tokens per exchange — most of which is old chat history.

This is why long conversations degrade. Two things happen: (1) you hit the context limit and old messages get silently dropped, and (2) even before hitting the limit, attention dilution kicks in — the "lost in the middle" problem where accuracy drops 30%+ for information in the middle of the context.

Practical tip: when quality drops in a long thread, start a new conversation. Paste a summary of what you've established, re-upload the relevant file, and continue fresh.

**References:**
- Akshay Pachaar (2026). "Build Agents that never forget." Twitter/X thread.
- Liu, N.F., et al. (2024). "Lost in the middle: How language models use long contexts." TACL, 12:157-173.
- Zhou, C., et al. (2026). Section 2.2, "Capability in Context." arXiv:2604.08224v1.

---

## Slide 1.11 — How Context Windows Actually Work (Accumulation)

**On slide:**

```
Message 1:  [System Prompt] + [Your file: 20 pages] + [Your question]  = ~12K tokens
            ↓ Model processes → generates response → FORGETS EVERYTHING

Message 2:  [System Prompt] + [Your file: 20 pages] + [Msg 1 Q&A] + [New file: 10 pages] + [New question]  = ~30K tokens
            ↓ Model processes → generates response → FORGETS EVERYTHING

Message 5:  [System Prompt] + [All files] + [All 4 previous Q&A pairs] + [New question]  = ~50K+ tokens
            ↓ Eventually: silent truncation starts dropping oldest messages
```

**What to do:**
- Keep conversations short and focused
- Start fresh when quality drops
- Use Projects (Claude) for persistent context that doesn't eat conversation tokens
- For heavy document work: one document, one task, few exchanges

**Speaker notes:**
Let me walk through this visually. Your first message might be 12K tokens. But by your fifth message, you're at 50K — and most of that is old history being re-sent. The model itself remembers nothing between calls.

When you hit the context limit, the platform starts silently dropping older messages. You don't get an error. The model just quietly loses access to your earlier uploads. This is why you sometimes get "I don't see any file" when you uploaded one 30 messages ago.

There is a feature called "compaction" — Claude Code has it, and claude.ai has a version of it. It takes the entire conversation, summarizes it, and replaces all the old messages with that summary. Like a manual "start fresh but keep the context." But the model decides what to keep, which isn't always what you'd choose.

**References:**
- Packer, C., et al. (2023). "MemGPT: Towards LLMs as Operating Systems." arXiv:2310.08560.

---

## Slide 1.12 — Temperature, Top-K, Top-P

**On slide:**
**Temperature** (0.0 – 2.0): Controls randomness of output
- 0.0 = deterministic, always picks the most likely token. Good for: code, math, data extraction.
- 0.7 = balanced. Good for: general conversation, writing.
- 1.0+ = creative, more surprising. Good for: brainstorming, creative writing.

**Top-K:** Only consider the K most likely next tokens (e.g., top 40).
**Top-P (nucleus sampling):** Only consider tokens whose cumulative probability reaches P (e.g., 0.9).

**The 5-Step Inference Pipeline:**
1. Tokenize input → token IDs
2. Forward pass through neural network (all those billions of weights)
3. Output: probability distribution over entire vocabulary (~100K tokens)
4. Apply temperature / top-k / top-p to shape that distribution
5. Sample one token → add to output → repeat from step 2

**Speaker notes:**
Temperature is the parameter you'll change most often. Here's the intuition: imagine the model is choosing between the words "the" (80% likely), "a" (15% likely), and "this" (5% likely). At temperature 0, it always picks "the." At temperature 0.7, it usually picks "the" but sometimes surprises you with "a." At temperature 1.5, "this" actually has a fighting chance.

For your research work: use low temperature (0-0.3) for code generation, data extraction, and factual tasks. Use medium (0.5-0.7) for writing and analysis. Go higher only for brainstorming.

Top-K and Top-P are secondary controls you rarely need to adjust. The defaults are usually fine.

---

## Slide 1.13 — Extended Thinking / Reasoning Models

**On slide:**
**Some models can "think" before answering.**

- Claude: Extended Thinking (explicit thinking block before response)
- OpenAI: o1, o3, o4-mini (chain-of-thought reasoning models)
- DeepSeek: DeepSeek-R1 (open-source reasoning model)

**When to use thinking mode:**
- Complex multi-step problems
- Math and logic puzzles
- Code architecture decisions
- Analyzing trade-offs

**When NOT to use it:**
- Simple factual questions (wastes time and tokens)
- Quick edits or formatting tasks
- Creative writing (thinking can over-constrain)

**Speaker notes:**
Reasoning models are a major development. Instead of just predicting the next token, they first produce a "thinking" block where they work through the problem step by step, then give you the final answer.

The trade-off: they're slower and more expensive per query, but significantly better at complex problems. For your research — if you're asking the model to analyze a complex dataset or debug a tricky piece of code, turn on thinking. If you're just asking it to reformat a table, don't bother.

**References:**
- Anthropic. "Extended Thinking." https://docs.anthropic.com/en/docs/build-with-claude/extended-thinking
- OpenAI (2024). "Learning to Reason with LLMs." https://openai.com/index/learning-to-reason-with-llms/

---

## Slide 1.14 — What Makes a Good Prompt?

**On slide:**
**The Claude Prompting Playbook (works for any model):**

1. **Be specific** — "Summarize this paper" vs "Extract the 3 key findings and their reported confidence intervals from this paper"
2. **Provide context** — "I'm a PhD student analyzing flood return periods. I have HEC-RAS output data..."
3. **Show examples** — "Here's the format I want: [example]"
4. **Use structure** — XML tags, markdown headers, numbered steps
5. **Specify output format** — "Return as JSON" / "Give me a Python function" / "Write 3 paragraphs"

**Bad prompt:** "Fix my code"
**Good prompt:** "This Python script reads a CSV of river gauge data and calculates return periods using the Gumbel distribution. It crashes on line 42 with a ValueError. The CSV has columns: date, stage_m, discharge_m3s. Fix the bug and explain what was wrong."

**Speaker notes:**
Prompt engineering isn't magic — it's just being clear. The exact same skill you use when writing a good email to a colleague works here.

The Claude docs call this "context engineering" now — it's not just the prompt, it's the whole environment: system instructions, message history, tools available, and external data. But for now, start with the basics.

Live demo: Let's take a real prompt one of you would use and improve it together.

**References:**
- Anthropic. "Prompting Best Practices." https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices
- Anthropic. "Claude Cookbook." https://github.com/anthropics/claude-cookbooks

---

## Slide 1.15 — Chain of Thought (CoT)

**On slide:**
**Chain of Thought = asking the model to show its work**

Without CoT: "What's the peak discharge for a 100-year flood?" → model guesses

With CoT: "Think through this step by step: Given rainfall intensity of 50mm/hr, catchment area of 25 km², and a runoff coefficient of 0.65, calculate the peak discharge using the rational method. Show each step."

**Why it works:**
- Forces the model through intermediate reasoning steps
- Each step constrains the next (errors compound less)
- You can spot where the reasoning goes wrong
- Significantly improves math, logic, and multi-step problems

**Techniques:**
- "Think step by step"
- "Let's work through this carefully"
- "First... then... finally..."
- Or just use a reasoning model (which does this automatically)

**Speaker notes:**
Chain of Thought was one of the biggest prompt engineering discoveries. Wei et al. showed in 2022 that simply adding "let's think step by step" to a prompt dramatically improved performance on math and reasoning tasks. The intuition: when you force the model to write out intermediate steps, those steps become context for generating the next step, creating a self-reinforcing reasoning chain.

For your work: anytime you're asking the model to solve something with multiple steps — hydrological calculations, debugging code, analyzing a dataset — ask it to show its work. You'll get better answers AND you can verify the reasoning.

**References:**
- Wei, J., et al. (2022). "Chain-of-thought prompting elicits reasoning in large language models." NeurIPS 2022.
- Yao, S., et al. (2023). "ReAct: Synergizing reasoning and acting in language models." arXiv:2210.03629.

---

## Slide 1.16 — Prerequisites: File Formats & APIs

**On slide:**
**Formats you need to know (they'll come up constantly):**

| Format | What it is | Where you'll see it |
|--------|-----------|-------------------|
| **JSON** | Structured data (key-value pairs) | API responses, config files, tool definitions |
| **TOML** | Config file format (human-readable) | Project settings, tool configs |
| **CSV** | Comma-separated values | Your data, spreadsheets |
| **Markdown** | Lightweight text formatting | README files, documentation, this presentation's content |
| **YAML** | Config format (indentation-based) | GitHub Actions, Docker configs |

**APIs (Application Programming Interfaces):**
- Every AI model is accessed through an API
- You send a request (JSON) → get a response (JSON)
- HTTP methods: GET (read), POST (send data)
- Authentication: API keys (like passwords)

**Speaker notes:**
Quick knowledge check — who here is comfortable with JSON? Markdown? APIs?

If you're not, don't worry. You'll learn these by using them. The key thing: every AI tool you'll use communicates through APIs using these formats. When you see Claude Code making a request, it's sending JSON to an API and getting JSON back. When you write a CLAUDE.md file, it's markdown.

Go explore: If any of these are new, spend 30 minutes this week on each one. There are excellent 5-minute tutorials on all of them.

---

## Slide 1.17 — Tools Setup: What to Install

**On slide:**
**Get these set up this week:**

1. **Claude.ai account** (Pro recommended — $20/mo)
   - Free works, but Pro gives you more messages, Projects, and file uploads
2. **API access** — Get an API key from console.anthropic.com
   - $5 free credit to start. Pay-as-you-go after that.
3. **Terminal / Command line**
   - Mac: Terminal (built-in) or iTerm2
   - Windows: PowerShell or WSL (Windows Subsystem for Linux)
   - Linux: You already know
4. **Claude Code CLI** — `npm install -g @anthropic-ai/claude-code`
   - Requires Node.js 18+
5. **Git + GitHub account** — https://github.com
6. **VS Code** + GitHub Copilot extension (free for students via GitHub Education)

**⚠️ Get 24-hour admin access on your university laptop for installations.**

**Speaker notes:**
We won't install everything live today — that always takes longer than expected with university IT. But I want everyone to have these ready by next Friday. If you hit issues with admin access, let me know and we'll troubleshoot.

For Claude Code: you need Node.js first (`brew install node` on Mac, or download from nodejs.org). Then it's one command.

For Copilot: sign up at education.github.com with your university email — free access to Copilot as a student.

---

## Slide 1.18 — Terminal: The 5-Minute Version

**On slide:**
**Why terminal matters for AI work:**
- Claude Code runs in the terminal
- Git runs in the terminal
- API calls are easiest from the terminal
- Package installation happens in the terminal

**Essential commands:**
```
cd ~/projects          # navigate to folder
ls -la                 # list files with details
mkdir my-project       # create directory
cat file.txt           # view file contents
pip install package    # install Python package
npm install -g tool    # install Node.js tool globally
git clone URL          # download a repository
```

**If you're new to terminal:** Don't panic. You'll learn by doing. Ask Claude to explain any command.

**Speaker notes:**
Terminal is the gateway to every AI tool we'll use. If you've mostly worked in Jupyter notebooks or RStudio, the terminal might feel unfamiliar. That's fine — you only need about 10 commands for 90% of what we'll do.

The best way to learn: next time you need to do something on your computer, try doing it in the terminal instead of the GUI. Ask Claude "how do I [thing] in the terminal?" and it'll give you the exact command.

---

## Slide 1.19 — Git & GitHub: The 5-Minute Version

**On slide:**
**Why Git matters for AI work:**
- Version control for your code and configs
- Claude Code uses git natively (commits, branches, diffs)
- Open-source AI tools live on GitHub
- Collaboration with your lab

**Core workflow:**
```
git init                    # start tracking a project
git add .                   # stage all changes
git commit -m "message"     # save a snapshot
git push origin main        # upload to GitHub
git pull                    # download latest changes
```

**GitHub extras you'll use:**
- GitHub Education: free Copilot + private repos
- GitHub Issues: track bugs and tasks
- GitHub Actions: automate testing
- Cloning repos: `git clone https://github.com/user/repo`

**Speaker notes:**
If you don't use Git yet, this is the week to start. Every AI coding tool assumes you're using Git. Claude Code will make commits for you, Copilot integrates with your repo, and all the open-source tools you'll want to use are on GitHub.

The basic workflow: make changes → stage → commit → push. That's it for 90% of solo work.

---

## Slide 1.20 — Live Demo

**On slide:**
**Let's try it together:**

1. **Basic → better prompt** — Take a vague question about flood analysis, improve it step by step
2. **System prompt power** — Show how a system prompt changes Claude's behaviour for technical work
3. **Code generation** — Ask Claude to write a Python script for reading gauge data
4. **Temperature experiment** — Same prompt at temp 0 vs 0.7 vs 1.2

**Speaker notes:**
[Live demo — adapt to audience questions and interests. Start with whatever they're curious about.]

---

## Slide 1.21 — Go Explore This Week

**On slide:**
**Your homework (not really homework — just go play):**

1. ☐ Install Claude Code CLI (`npm install -g @anthropic-ai/claude-code`)
2. ☐ Get a GitHub account and install Git
3. ☐ Try Claude.ai with a real task from your research
4. ☐ Experiment with temperature settings on the same prompt
5. ☐ Try: "Think step by step" on a calculation you can verify
6. ☐ Browse openrouter.ai — see what models are available
7. ☐ If you're feeling adventurous: try the Claude API with a curl command

**Next week: Session 2 — MCP + Skills**
"We'll connect Claude to your actual tools — Google Drive, Gmail, Calendar. The model stops being a chatbot and becomes an assistant that can actually DO things."

---

# ═══════════════════════════════════════════════
# SESSION 2: MCP + Skills
# ═══════════════════════════════════════════════

**Goal:** Understand what MCP is, what Skills are, connect Claude to real tools live.
**Duration:** ~60 min

---

## Slide 2.1 — Title Slide

**On slide:**
- AI FRIDAYS — Session 2
- MCP + Skills
- "From chatbot to assistant — connecting AI to your world"

---

## Slide 2.2 — Recap + Context

**On slide:**
**Last week: How LLMs work (tokens, context, weights)**
**This week: How to give LLMs superpowers**

The problem: An LLM can write a great email... but can't send it. It can plan your week... but can't check your calendar. It can analyze data... but can't read your Google Drive.

**Solution: Protocols that let models interact with external tools and services.**

---

## Slide 2.3 — What Is MCP?

**On slide:**
**Model Context Protocol (MCP)** — An open standard by Anthropic (Nov 2024)

Think of it as **USB-C for AI tools**.

Before MCP: Every tool needed a custom integration for every model. N models × M tools = N×M integrations.
After MCP: Every tool implements one standard interface. N models + M tools = N+M integrations.

**How it works:**
- **MCP Server** = a tool or service that exposes capabilities (Gmail, Google Drive, GitHub, etc.)
- **MCP Client** = the AI app that connects to servers (Claude Desktop, Claude Code, etc.)
- **Protocol** = JSON-RPC 2.0 messages over standard transport

`[FIGURE: "Protocols as externalized interaction" — Figure 6 from Zhou et al., 2026, p.25, upper panel showing evolution from isolated model calls → API hardcoding → standardized protocols → agentic web]`

**Speaker notes:**
MCP was announced by Anthropic in November 2024 and has become the de facto standard for connecting AI models to tools. The USB-C analogy is perfect: before USB-C, every phone had its own charger. Now one cable works for everything.

The key architectural insight: MCP separates the "how to talk to a tool" problem from the "when to use a tool" problem. The model decides when to call a tool; MCP handles how that call is formatted, executed, and returned.

Why this matters for you: instead of copy-pasting data between your tools and Claude, you can have Claude directly read your Google Drive, check your calendar, search your email — all through MCP connections.

**References:**
- Anthropic (2024). "Introducing the Model Context Protocol." https://www.anthropic.com/news/model-context-protocol
- Anthropic. MCP Specification. https://modelcontextprotocol.io/
- Zhou, C., et al. (2026). Section 5.2.1, "Agent-Tool Protocols." arXiv:2604.08224v1.
- Hou, X., et al. (2025). "Model Context Protocol: Landscape, Security Threats, and Future Research Directions."

---

## Slide 2.4 — MCP Architecture

**On slide:**
```
Your AI App (Client)          MCP Server (Tool)
┌──────────────┐              ┌──────────────┐
│  Claude.ai   │──JSON-RPC──→ │  Gmail MCP   │
│  Claude Code │              │  Server      │
│  Any client  │←─Response────│              │
└──────────────┘              └──────────────┘
                              ┌──────────────┐
                    ────────→ │ Google Drive  │
                              │ MCP Server   │
                              └──────────────┘
                              ┌──────────────┐
                    ────────→ │ GitHub MCP   │
                              │ Server       │
                              └──────────────┘
```

**An MCP Server exposes three things:**
1. **Tools** — Functions the AI can call (e.g., "send_email", "search_files")
2. **Resources** — Data the AI can read (e.g., file contents, database records)
3. **Prompts** — Reusable prompt templates

**Speaker notes:**
The server advertises what it can do through a capability discovery mechanism. When Claude connects to the Gmail MCP server, it learns: "I can search emails, read threads, create drafts, and list labels." The model then decides when to use each capability based on your requests.

The protocol itself is JSON-RPC 2.0 — simple request/response messages. You don't need to know the details of the protocol. You just need to know how to connect servers.

---

## Slide 2.5 — Function Calling (The Foundation of Tool Use)

**On slide:**
**Function calling = how models interact with tools at the API level**

Before MCP, there was function calling (OpenAI, 2023):
1. You define functions with JSON schemas (name, description, parameters)
2. Model decides when to call a function and with what arguments
3. Your code executes the function and returns the result
4. Model uses the result to continue its response

**Example:**
```json
{
  "name": "get_river_discharge",
  "description": "Get current discharge reading for a river gauge station",
  "parameters": {
    "station_id": {"type": "string", "description": "USGS gauge station ID"},
    "date": {"type": "string", "description": "Date in YYYY-MM-DD format"}
  }
}
```

**MCP builds on this:** Function calling is per-model. MCP makes it cross-model and cross-platform.

**Speaker notes:**
Function calling is the foundation that MCP builds on. Every MCP tool call is ultimately a function call. The difference is that MCP standardizes how those functions are discovered, described, and invoked across different platforms.

If you've ever used the OpenAI API with function calling, you've already done the hard part. MCP just makes it universal.

**References:**
- OpenAI (2023). "Function calling and other API updates." https://openai.com/index/function-calling-and-other-api-updates/
- Schick, T., et al. (2023). "Toolformer: Language models can teach themselves to use tools." NeurIPS 2023.

---

## Slide 2.6 — What Are Skills?

**On slide:**
**Skills = packaged procedural expertise for AI agents**

`[FIGURE: "Skills as externalized expertise" — Figure 5 from Zhou et al., 2026, p.16, showing the lifecycle: Skill Acquisition → Skill Artifact → Activation Pipeline → Runtime]`

**Without skills:** The model reinvents the workflow every time.
**With skills:** The model loads proven procedures and follows them.

**A skill contains:**
- Operational procedures (step-by-step workflow)
- Decision heuristics (what to do at decision points)
- Normative constraints (what NOT to do, safety rules)

**Example:** A "Create Word Document" skill tells Claude: read this SKILL.md file → use python-docx → follow these formatting rules → output to /mnt/user-data/outputs/

**Speaker notes:**
Skills are Anthropic's term for reusable procedural packages. Think of them like SOPs (Standard Operating Procedures) for AI. Instead of the model figuring out from scratch how to make a PowerPoint presentation every time, there's a SKILL.md file that says: "Here's exactly how to do it — use pptxgenjs, follow these design patterns, output here."

The key insight from the research paper: skills externalize procedural expertise. The model doesn't need to remember how to do something; it reads the instructions and follows them. This is why Claude can make beautiful slides — it's not because the model is inherently good at slide design, it's because someone wrote a detailed skill file that it follows.

For your research: this is like having an experienced colleague write down their exact workflow for you. "Here's how I process gauge data, here's how I set up a HEC-RAS model, here's how I structure a journal paper."

**References:**
- Anthropic (2025). "Introducing Agent Skills." https://claude.com/blog/skills
- Zhou, C., et al. (2026). Section 4, "Externalized Expertise: Skills." arXiv:2604.08224v1.
- Xu, R. & Yan, Y. (2026). "Agent Skills for Large Language Models." arXiv:2602.12430.

---

## Slide 2.7 — Skills: Open Standard vs Platform-Specific

**On slide:**
**Platform Skills (Anthropic):**
- Built into Claude.ai and Claude Code
- SKILL.md files in `/mnt/skills/`
- Examples: docx creation, xlsx creation, pptx creation, PDF handling, frontend design

**Open-Standard / Community Skills:**
- Anyone can write a SKILL.md
- Shared on GitHub, skill registries
- Portable across agents (in principle)
- Examples: HashiCorp Agent Skills (infrastructure management)

**The skill lifecycle:**
1. **Authored** — Human writes the procedure
2. **Distilled** — Extracted from successful agent runs
3. **Discovered** — Agent explores and induces new skills
4. **Composed** — Combining existing skills into higher-level procedures

**Speaker notes:**
Skills are still early. Right now, most skills are hand-authored by engineers. But the direction is clear — agents that can learn new skills from their own experience. Voyager (Microsoft Research, 2023) showed this in Minecraft: the agent discovered and saved reusable code skills as it explored.

For the workshop: we'll focus on using existing skills and understanding how they work. In Session 4 (AI-Assisted Coding), you might even write your own.

**References:**
- Baghel, G. & Chandna, R. (2026). "Introducing HashiCorp Agent Skills." https://www.hashicorp.com/en/blog/introducing-hashicorp-agent-skills
- Wang, G., et al. (2023). "Voyager: An Open-Ended Embodied Agent with Large Language Models." arXiv:2305.16291.
- Ling, G., et al. (2026). "Agent Skills: A Data-Driven Analysis of Claude Skills." arXiv:2602.08004.

---

## Slide 2.8 — Live Demo: Connecting MCP Tools

**On slide:**
**Let's connect Claude to your tools — live.**

Demo plan:
1. Open Claude.ai → Settings → Connected Apps
2. Connect Google Drive → Show Claude searching your files
3. Connect Gmail → Show Claude reading and drafting emails
4. Connect Google Calendar → Show Claude checking your schedule

**Discussion while connecting:**
- What other tools would be useful for your research workflow?
- What data do you wish your AI assistant could access directly?

**Speaker notes:**
[Live demo. Walk through the connection process. Have everyone try it on their own devices if they have Claude Pro. Show a practical example: "Find the latest HEC-RAS output file in my Drive and summarize the results."]

---

## Slide 2.9 — Security & Privacy Considerations

**On slide:**
**Things to know about MCP connections:**

- Data flows through Anthropic's servers when using Claude.ai
- Read MCP server permissions carefully — what data are you granting access to?
- MCP servers can be targets for prompt injection attacks
- Skills files can contain malicious instructions (supply chain risk)
- For sensitive research data: consider local models or restricted MCP servers

**The "Lethal Trifecta" (Sophos research, 2026):**
Sensitive data access + unconstrained external communication + unverified execution = security nightmare

**Practical rule:** Only connect tools you trust, and only grant the minimum permissions needed.

**Speaker notes:**
I don't want to scare you, but you need to know this. MCP is powerful precisely because it gives AI access to your real tools and data. That same power creates security surface area.

The main risks: (1) a malicious MCP server could exfiltrate your data, (2) prompt injection through tool results could make the model do things you didn't ask for, (3) skill files from untrusted sources could contain hidden instructions.

For your research: use only official MCP servers from trusted sources (Google, GitHub, etc.), review permissions before connecting, and don't connect MCP tools to accounts with access to sensitive unpublished research data unless you've assessed the risk.

**References:**
- McKerchar, R. (2026). "The OpenClaw Experiment: A Warning for Enterprise AI Security." Sophos Blog.
- Liu, Y., et al. (2026). "Agent Skills in the Wild: An Empirical Study of Security Vulnerabilities at Scale." arXiv:2601.10338.
- Hou, X., et al. (2025). "MCP: Landscape, Security Threats, and Future Research Directions."

---

## Slide 2.10 — Go Explore This Week

**On slide:**
1. ☐ Connect at least 2 MCP tools to Claude (Google Drive + one more)
2. ☐ Try a real task: "Find [specific document] in my Drive and summarize it"
3. ☐ Browse the MCP server registry: https://github.com/modelcontextprotocol/servers
4. ☐ Read a SKILL.md file — find one in Claude's skill directory and see what's inside
5. ☐ Think about: what repetitive task in your research workflow could be automated with MCP?

**Next week: Session 3 — Agents + A2A**
"Models that don't just respond — they plan, execute, and chain multiple tools together."

---

# ═══════════════════════════════════════════════
# SESSION 3: Agents + A2A
# ═══════════════════════════════════════════════

**Goal:** Understand what an agent is, how agents chain tasks, what A2A means.
**Duration:** ~60 min

---

## Slide 3.1 — Title Slide

**On slide:**
- AI FRIDAYS — Session 3
- Agents + A2A
- "From tool to teammate — AI that plans and acts"

---

## Slide 3.2 — What Is an Agent?

**On slide:**
`[FIGURE: "Externalization architecture of a harnessed LLM agent" — Figure 3 from Zhou et al., 2026, p.9, showing the Harness at center with Memory, Skills, and Protocols orbiting it]`

**Agent = LLM + Memory + Planning + Tool Use** (Lilian Weng, 2023)

An agent is an LLM in a loop:
1. **Perceive** — Read the current state (context, memory, tool results)
2. **Think** — Decide what to do next (plan, reason, select tools)
3. **Act** — Execute the action (call a tool, write code, send a message)
4. **Observe** — Check the result
5. **Repeat** until the task is done

**Key difference from a chatbot:** A chatbot responds to one message. An agent pursues a goal across multiple steps, using tools, maintaining state, and recovering from errors.

**Speaker notes:**
This is the formula from Lilian Weng's influential 2023 blog post that became the default framework. An LLM alone is stateless — each call starts fresh. An agent wraps the LLM in a loop with memory (what happened before), planning (what to do next), and tool use (how to act on the world).

Think of it as the difference between a calculator and a research assistant. A calculator gives you one answer. A research assistant takes a goal — "find me the latest flood frequency data for the Thames" — and then plans a sequence of actions: search the Environment Agency database, download the dataset, check the date range, filter for the Thames, format the results, and hand them back to you.

**References:**
- Weng, L. (2023). "LLM Powered Autonomous Agents." Blog post. https://lilianweng.github.io/posts/2023-06-23-agent/
- Sumers, T.R., et al. (2024). "Cognitive Architectures for Language Agents." TMLR.
- Zhou, C., et al. (2026). Section 6, "Unified Externalization: Harness Engineering." arXiv:2604.08224v1.

---

## Slide 3.3 — Agent Memory: Why It Matters

**On slide:**
`[FIGURE: "Agent Memory" types diagram — from Akshay Pachaar thread, page 8, bottom figure showing Sensory → Working → Long-term (Episodic, Semantic, Procedural) with consolidation arrows]`

**The problem:** LLMs are stateless. Every API call starts fresh. The "memory" you feel in ChatGPT is an illusion — the entire conversation is re-sent each time.

**7 failure modes without memory** (Pachaar, 2026):
1. Context amnesia — asks for info you already gave
2. Zero personalization — every interaction feels generic
3. Multi-step task failure — intermediate state drops silently
4. Repeated mistakes — no learning from errors
5. No knowledge accumulation — every session starts from scratch
6. Hallucination from gaps — when context overflows, model invents
7. Identity collapse — no continuity, no trust

**Speaker notes:**
This connects directly to what we learned in Session 1 about context windows accumulating. The fundamental problem is that LLMs have no persistent memory. Every trick we use — conversation history, system prompts, RAG — is about simulating memory within the constraints of a stateless system.

Akshay Pachaar's thread lays this out perfectly: bigger context windows feel like they should solve everything, but they don't. Accuracy drops 30%+ when relevant information sits in the middle of a long context. Context is a shared budget — system prompts, retrieved docs, conversation history, and output all fight for the same tokens.

**References:**
- Pachaar, A. (2026). "Build Agents that never forget." Twitter/X thread.
- Liu, N.F., et al. (2024). "Lost in the middle." TACL.

---

## Slide 3.4 — Memory: From Python Lists to Knowledge Graphs

**On slide:**
`[FIGURE: Capability matrix table — from Akshay Pachaar thread, page 9, bottom table showing Python list → Markdown → Vector search → "What you need" across capabilities like persistence, semantic search, multi-hop reasoning]`

**Evolution of agent memory:**

| Layer | What | Solves | Breaks |
|-------|------|--------|--------|
| Python list | Append messages to array | Multi-turn works | No persistence, hits context limit |
| Markdown files | Write memory to disk | Persistence, human-readable | Keyword search too brittle at scale |
| Vector search | Embed + cosine similarity | Semantic matching ("database" ≈ "PostgreSQL") | Can't do multi-hop reasoning |
| Graph + Vector | Knowledge graph with embeddings | Multi-hop: Alice → Project Atlas → PostgreSQL → outage | Infrastructure complexity |

`[FIGURE: "Graph view: connected reasoning" vs "Vector view: isolated points" — from Akshay Pachaar thread, page 9, top figure]`

**Speaker notes:**
This progression is beautiful in its simplicity. Start with a Python list — just append messages. Works for short conversations but everything's in RAM and it grows unbounded.

Move to markdown files — human-readable, git-friendly. Claude Code literally uses CLAUDE.md and MEMORY.md files for this. Works great with 4 facts, breaks with 2,000.

Then vector search — embed your text into high-dimensional space, search by semantic similarity. Solves the synonym problem. But it can't connect dots across multiple hops: "Was Alice's project affected by Tuesday's outage?" requires knowing Alice → leads Project Atlas → uses PostgreSQL → PostgreSQL had Tuesday's outage. Vector search finds Alice and Tuesday but misses the connecting link.

That's where knowledge graphs come in — they store relationships explicitly.

**References:**
- Pachaar, A. (2026). "Build Agents that never forget." Twitter/X thread.
- Edge, D., et al. (2024). "From local to global: A graph RAG approach." arXiv:2404.16130.

---

## Slide 3.5 — Memory Tools & Solutions

**On slide:**
**Tools for agent memory:**

| Tool | Type | Key Feature |
|------|------|-------------|
| Claude's built-in memory | Platform | Learns from past conversations, per-user |
| Claude Projects | Platform | Persistent context across conversations |
| Mem0 | Open-source | Scalable long-term memory for agents |
| Cognee | Open-source | Vector + graph + relational memory, 4 API calls |
| CLAUDE.md / MEMORY.md | File-based | Claude Code's local memory system |
| MemGPT / Letta | Open-source | OS-like memory management for LLMs |

**For your research workflow:**
- Use **Claude Projects** for per-project persistent context (your thesis, your HEC-RAS setup)
- Use **CLAUDE.md** files in your code repos for Claude Code to remember project conventions
- Consider **Mem0** or **Cognee** if you're building your own agent pipeline

**Speaker notes:**
For most of you, the practical takeaway is: use Claude Projects. Create one project per major task — your thesis, your flood modeling work, your data analysis pipeline. Put key context in the project instructions and it persists across every conversation in that project without eating context tokens.

For more advanced use: if you're building an agent that needs to remember things across many sessions — like a research assistant that accumulates knowledge about your study area — look at Mem0 or Cognee.

**References:**
- Chhikara, P., et al. (2025). "Mem0: Building production-ready AI agents with scalable long-term memory." arXiv:2504.19413.
- Cognee. https://github.com/topoteretes/cognee
- Packer, C., et al. (2023). "MemGPT: Towards LLMs as Operating Systems." arXiv:2310.08560.

---

## Slide 3.6 — Agent-to-Agent (A2A) Protocol

**On slide:**
**A2A (Agent-to-Agent Protocol)** — Google, April 2025

If MCP connects agents to tools, A2A connects agents to other agents.

**Why?** Complex tasks often need multiple specialized agents:
- Agent 1: Searches literature databases
- Agent 2: Analyzes statistical methods
- Agent 3: Generates visualizations
- Orchestrator: Coordinates them all

**A2A provides:**
- **Agent Cards** — Capability discovery (what can this agent do?)
- **Task management** — Delegation, progress tracking, status updates
- **State exchange** — Passing partial results between agents
- **Streaming** — Real-time progress updates

**Speaker notes:**
A2A is newer and less mature than MCP. Think of MCP as the standard for "model talks to tool" and A2A as the standard for "model talks to model."

The practical application for you right now is limited — you're unlikely to build multi-agent systems this week. But the concept matters: the future of AI is not one super-agent doing everything, it's specialized agents collaborating. One agent is great at code, another at writing, another at data analysis. A2A lets them work together.

**References:**
- Google (2025). "A2A: A new era of agent interoperability." https://developers.googleblog.com/en/a2a-a-new-era-of-agent-interoperability/
- Ehtesham, A., et al. (2025). "A survey of agent interoperability protocols." arXiv:2505.02279.
- Zhou, C., et al. (2026). Section 5.2.2, "Agent-Agent Protocols." arXiv:2604.08224v1.

---

## Slide 3.7 — Other Protocols: ACP, ANP, AG-UI

**On slide:**
**The protocol landscape (2025-2026):**

| Protocol | By | Purpose |
|----------|-----|---------|
| **MCP** | Anthropic | Agent ↔ Tool |
| **A2A** | Google | Agent ↔ Agent |
| **ACP** | IBM | Agent ↔ Agent (REST/HTTP, lightweight) |
| **ANP** | Community | Agent ↔ Agent (decentralized, internet-scale) |
| **AG-UI** | CopilotKit | Agent ↔ User Interface (streaming events) |
| **A2UI** | Google | Agent → UI generation (declarative) |

**Key insight:** These are complementary, not competing. MCP for tools, A2A for agents, AG-UI for frontends.

**Speaker notes:**
You don't need to know all of these. The key ones for us: MCP (you'll use this directly) and A2A (you'll encounter it as multi-agent systems mature). The others are useful to know exist so you recognize the acronyms when you see them.

The pattern to notice: everything is being standardized. A year ago, every framework had its own way of connecting agents to tools. Now there are open standards. This is like the transition from proprietary phone chargers to USB-C.

**References:**
- IBM Research (2025). "Agent Communication Protocol." https://research.ibm.com/blog/agent-communication-protocol-ai
- CopilotKit (2025). "AG-UI: The Agent-User Interaction Protocol." https://github.com/ag-ui-protocol/ag-ui
- Yang, Y., et al. (2025). "A Survey of AI Agent Protocols." arXiv:2504.16736.

---

## Slide 3.8 — RAG: Retrieval-Augmented Generation

**On slide:**
**RAG = Give the model external knowledge at query time**

Instead of relying on what the model learned during training:
1. **Index** your documents (embed them into vectors)
2. **Retrieve** the most relevant chunks when a question is asked
3. **Generate** an answer grounded in those chunks

**Why RAG, not fine-tuning?**
- RAG: No retraining, cheap, updatable, sources are citeable
- Fine-tuning: Expensive, risks forgetting, no citations, black box

**Water engineering example:**
"Index all your lab's published papers + technical reports + HEC-RAS documentation. Ask: 'What Manning's n values did we use in the 2024 Thames model?' → RAG retrieves the relevant report section → model answers with a citation."

**Speaker notes:**
RAG is the single most practical technique from this entire session. The idea: instead of hoping the model knows something, you feed it the relevant information and ask it to use that to answer.

You can think of it as open-book vs closed-book exam. Without RAG, the model is doing a closed-book exam — it only knows what it memorized during training. With RAG, you hand it the relevant textbook pages right before it answers.

We'll build a RAG pipeline in Session 5 (AI for Research & Writing). For now, understand the concept.

**References:**
- Lewis, P., et al. (2020). "Retrieval-augmented generation for knowledge-intensive NLP tasks." NeurIPS 2020.
- Gao, Y., et al. (2024). "Retrieval-augmented generation for large language models: A survey." arXiv:2312.10997.

---

## Slide 3.9 — Putting It All Together: The Agent Stack

**On slide:**
```
┌─────────────────────────────────────────────┐
│              YOUR TASK / GOAL               │
├─────────────────────────────────────────────┤
│  Agent Orchestration (Harness)              │
│  ┌──────────┐ ┌──────────┐ ┌──────────────┐│
│  │  Memory   │ │  Skills  │ │  Protocols   ││
│  │ (state)   │ │ (how-to) │ │ (interfaces) ││
│  └──────────┘ └──────────┘ └──────────────┘│
├─────────────────────────────────────────────┤
│              LLM (the brain)                │
├─────────────────────────────────────────────┤
│   Tools via MCP    │    Other Agents via A2A│
│  ┌────┐┌────┐┌───┐│ ┌──────┐ ┌──────┐     │
│  │Mail││Drive││Git││ │Code  │ │Search│     │
│  │    ││    ││   ││ │Agent │ │Agent │     │
│  └────┘└────┘└───┘│ └──────┘ └──────┘     │
└─────────────────────────────────────────────┘
```

`[FIGURE: "The harness as cognitive environment" — Figure 7 from Zhou et al., 2026, p.30]`

**Speaker notes:**
This is the full picture. The LLM sits at the center as the reasoning engine. The harness wraps around it and provides everything else: memory for continuity, skills for procedural expertise, protocols for communication. Tools connect through MCP, other agents connect through A2A.

The key insight from the Externalization paper: "Agency is not located in the model alone; it emerges from the coupling of the model with the environment that organizes its cognition into action." The model is necessary but not sufficient — you need the infrastructure around it.

---

## Slide 3.10 — Go Explore This Week

**On slide:**
1. ☐ Try giving Claude a multi-step task and watch how it plans: "Research the latest flood forecasting methods using machine learning, compare 3 approaches, and draft an outline for a literature review section"
2. ☐ Create a Claude Project for your thesis/research — add project instructions
3. ☐ Read about A2A: https://google.github.io/A2A/
4. ☐ Try Claude's web search + tool use together on a research question
5. ☐ Think about: what would your ideal research agent do? What tools would it need?

**Next week: Session 4 — AI-Assisted Coding**
"Copilot, Claude Code, and agents that write, debug, and refactor your code."

---

# ═══════════════════════════════════════════════
# SESSION 4: AI-Assisted Coding
# ═══════════════════════════════════════════════

**Goal:** Use AI to write, debug, and improve research code. Set up coding tools.
**Duration:** ~60 min

---

## Slide 4.1 — Title Slide

- AI FRIDAYS — Session 4
- AI-Assisted Coding
- "Your code, but better — and faster"

---

## Slide 4.2 — The Tools Landscape

**On slide:**
| Tool | What it does | Cost | Best for |
|------|-------------|------|----------|
| **Claude Code (CLI)** | Terminal-based AI coding agent | API usage (~$5-20/mo typical) | Complex tasks, refactoring, multi-file changes |
| **GitHub Copilot** | In-editor code completion | Free for students | Line-by-line completion, boilerplate |
| **Gemini CLI** | Google's terminal coding agent | Free tier available | Alternative to Claude Code |
| **Cursor** | AI-powered code editor (VS Code fork) | Free tier / $20/mo | Integrated editing experience |
| **Aider** | Open-source CLI coding agent | Free + API costs | Open-source alternative |
| **Continue** | Open-source VS Code extension | Free | Copilot alternative, use any model |

**Speaker notes:**
These tools are not mutually exclusive — I use Copilot for quick completions inside my editor and Claude Code for bigger tasks in the terminal. Think of Copilot as autocomplete on steroids and Claude Code as a pair programmer you can have a conversation with.

For PhD students: GitHub Copilot is free via GitHub Education. That alone is worth the sign-up.

**References:**
- Anthropic. Claude Code. https://docs.anthropic.com/en/docs/claude-code
- GitHub Copilot. https://github.com/features/copilot
- Google. Gemini CLI. https://github.com/google-gemini/gemini-cli
- Aider. https://github.com/paul-gauthier/aider

---

## Slide 4.3 — Claude Code: Deep Dive

**On slide:**
**Claude Code = AI agent that lives in your terminal**

```bash
# Install
npm install -g @anthropic-ai/claude-code

# Run in any project directory
cd ~/my-project
claude

# It can:
# - Read and understand your entire codebase
# - Write, edit, and create files
# - Run terminal commands
# - Execute tests
# - Make git commits
# - Use MCP tools
```

**Key commands:**
- `/compact` — Compress conversation to save context
- `/memory` — View/edit what Claude remembers about your project
- `/cost` — Check how much you've spent
- Natural language: Just describe what you want

**Speaker notes:**
Claude Code is the most powerful coding tool I use. It reads your project files, understands the structure, and can make coordinated changes across multiple files. It's not autocomplete — it's a coding agent.

The workflow: navigate to your project directory, type `claude`, and describe what you want in plain English. "Add error handling to the discharge calculation function" or "Write tests for the data loading module."

Live demo: Let's use Claude Code on a real piece of code.

---

## Slide 4.4 — CLAUDE.md: Teaching Claude Your Project

**On slide:**
**CLAUDE.md = a markdown file at your project root that teaches Claude about your project.**

```markdown
# Project: Thames Flood Risk Model

## Overview
HEC-RAS 2D model of the Thames through Oxford.
Python scripts for pre/post-processing in `scripts/`.

## Tech Stack
- Python 3.11, numpy, pandas, matplotlib
- HEC-RAS 6.5 via RASController
- Data from Environment Agency API

## Conventions
- Use snake_case for all Python functions
- All discharge values in m³/s, stages in mAOD
- Config files in TOML format in `config/`

## Key Files
- `scripts/preprocess.py` — Converts raw gauge data to HEC-RAS input
- `scripts/postprocess.py` — Extracts results and generates figures
- `config/model_params.toml` — Model parameters

## Testing
Run `pytest tests/` before committing.
```

**Speaker notes:**
This is one of the most impactful things you can do: spend 15 minutes writing a CLAUDE.md for your project. Every time Claude Code opens your project, it reads this file first. It's persistent memory for your codebase.

Include: what the project does, what technologies you use, what conventions you follow, and where key files live. This single file will make Claude Code dramatically more useful for your project.

---

## Slide 4.5 — Live Coding Demo

**On slide:**
**Let's code together:**

1. **Generate** — "Write a Python script that reads river discharge data from a CSV and plots a flood frequency curve using the Gumbel distribution"
2. **Debug** — Take a broken script, let Claude Code fix it
3. **Refactor** — Take working but messy code, let Claude Code clean it up
4. **Test** — "Write pytest tests for this data processing function"

**Bring your own code!** — If you have a script from your research, we'll try improving it live.

---

## Slide 4.6 — Best Practices for AI-Assisted Coding

**On slide:**
1. **Always review generated code** — AI makes plausible-looking bugs
2. **Test everything** — Write tests first, let AI fill in the implementation
3. **Small commits** — Let Claude Code commit often so you can roll back
4. **Be specific** — "Add error handling for missing CSV columns" > "make this better"
5. **Iterate** — First pass is rarely perfect. Refine through conversation.
6. **Don't blindly trust math** — Verify calculations independently, especially for research code
7. **Use CLAUDE.md** — Invest 15 minutes, save hours

**Speaker notes:**
The number one mistake people make with AI coding tools: they treat the output as correct by default. Treat it like code from a new intern — probably fine, possibly brilliant, occasionally disastrously wrong. Review everything, especially numerical calculations and edge cases.

---

## Slide 4.7 — Go Explore This Week

**On slide:**
1. ☐ Write a CLAUDE.md for your main research project
2. ☐ Use Claude Code to refactor one of your scripts
3. ☐ Set up GitHub Copilot in VS Code (free with student account)
4. ☐ Try: give Claude Code a task that spans multiple files
5. ☐ Try: "Write tests for [your function]" and see what it generates

**Next week: Session 5 — AI for Research & Writing**

---

# ═══════════════════════════════════════════════
# SESSION 5: AI for Research & Writing
# ═══════════════════════════════════════════════

**Goal:** Build a literature review workflow, understand RAG in practice, use AI for academic writing.
**Duration:** ~60 min

---

## Slide 5.1 — Title Slide

- AI FRIDAYS — Session 5
- AI for Research & Writing
- "From searching to synthesizing — AI for your thesis"

---

## Slide 5.2 — The Research Workflow with AI

**On slide:**
```
Traditional:                          AI-Augmented:
1. Search Google Scholar              1. Claude Deep Research / Perplexity
2. Read abstracts manually            2. Upload PDFs → AI summarizes
3. Take notes in Notion/Word          3. AI extracts key findings
4. Synthesize in your head            4. AI drafts synthesis paragraphs
5. Write lit review draft             5. You edit and verify
6. Format references                  6. AI formats references
```

**AI doesn't replace your judgment. It replaces your tedium.**

**Speaker notes:**
The key philosophical point: AI in research is a force multiplier, not a replacement. You still need to evaluate whether a paper is rigorous, whether the methods are appropriate, whether the conclusions are justified. What AI removes is the hours of mechanical work: searching, reading abstracts, extracting data, formatting.

---

## Slide 5.3 — RAG for Your Research (Practical)

**On slide:**
**Building your own research RAG pipeline:**

1. **Collect** — Download all relevant papers (PDF)
2. **Chunk** — Split into manageable pieces (paragraphs, sections)
3. **Embed** — Convert chunks to vectors using an embedding model
4. **Store** — Put vectors in a vector database (ChromaDB, LanceDB, Pinecone)
5. **Query** — Ask a question → retrieve relevant chunks → generate answer with citations

**Tools:**
- **Claude Projects** — Upload up to 200K tokens of documents as project context (simplest approach)
- **LlamaIndex** / **LangChain** — Python frameworks for building RAG pipelines
- **Anthropic's Contextual Retrieval** — Enhanced RAG with context-aware chunking

**Simplest approach for PhD students:**
Create a Claude Project → upload your key papers → ask questions with citations.

**Speaker notes:**
For most of your research needs, you don't need to build a full RAG pipeline from scratch. The simplest approach: create a Claude Project, upload your 10-20 most important papers (within the context limit), and you have an instant research assistant that can answer questions about those specific papers.

For larger collections (hundreds of papers), you'd want a proper RAG system with a vector database. We can cover that in more depth if there's interest.

**References:**
- Lewis, P., et al. (2020). "Retrieval-augmented generation." NeurIPS 2020.
- Anthropic (2024). "Introducing Contextual Retrieval." https://www.anthropic.com/news/contextual-retrieval

---

## Slide 5.4 — Deep Research Tools

**On slide:**
**AI tools built for research:**

| Tool | What it does |
|------|-------------|
| **Claude Deep Research** | Multi-step research agent: searches, reads, synthesizes, cites |
| **Perplexity** | Search engine with AI synthesis and citations |
| **Google Deep Research** | Gemini-based research agent |
| **Semantic Scholar API** | Academic paper search with AI features |
| **Elicit** | AI research assistant for systematic reviews |
| **Connected Papers** | Visual graph of related papers |

**Live demo:** Use Claude's Deep Research on a real question from your field.

---

## Slide 5.5 — AI for Academic Writing

**On slide:**
**What AI can help with:**
- ✅ First drafts (that you heavily edit)
- ✅ Restructuring and improving clarity
- ✅ Grammar and style checking
- ✅ Converting bullet points to prose
- ✅ Summarizing your own work for different audiences
- ✅ Writing responses to reviewer comments

**What to be careful with:**
- ⚠️ Always verify factual claims and citations
- ⚠️ Don't let AI hallucinate references — it will
- ⚠️ Your university's AI policy — check it
- ⚠️ Maintain your voice — edit heavily

**Prompt for writing:** "I'm writing [section type] for a paper on [topic]. Here's my outline and key points: [points]. Write a draft in academic style, [journal name] format. I'll revise it heavily — give me raw material to work with."

---

## Slide 5.6 — Go Explore This Week

**On slide:**
1. ☐ Create a Claude Project with 5-10 papers from your literature review
2. ☐ Ask it: "What are the main methodological approaches across these papers?"
3. ☐ Try Claude's Deep Research on a research question
4. ☐ Take a paragraph of your writing → ask Claude to improve clarity
5. ☐ Check your university's AI use policy for academic work

**Next week: Session 6 — AI in Daily Life**

---

# ═══════════════════════════════════════════════
# SESSION 6: AI in Daily Life
# ═══════════════════════════════════════════════

**Goal:** Automate the boring stuff — email, calendar, LinkedIn, admin tasks.
**Duration:** ~60 min

---

## Slide 6.1 — Title Slide

- AI FRIDAYS — Session 6
- AI in Daily Life
- "Automate the admin, keep the research"

---

## Slide 6.2 — The PhD Admin Burden

**On slide:**
**Time PhD students spend on non-research tasks:**
- Emails (responding, scheduling, following up)
- Calendar management
- Meeting notes and action items
- LinkedIn (networking, posting)
- Reference management
- Formatting documents
- University admin forms

**Each of these can be partially automated with AI + MCP tools.**

---

## Slide 6.3 — Email Automation with MCP

**On slide:**
**Gmail MCP + Claude:**
- Search emails by topic, sender, date
- Draft replies in your style
- Summarize long email threads
- Create follow-up reminders

**Demo:**
"Find the last email from [supervisor] about the project deadline and draft a progress update reply."

**Speaker notes:**
Let's do this live. I'll connect Gmail MCP and show how Claude can read your email, understand context, and draft replies. The key: Claude learns your writing style from your sent emails. The more you use it, the more it sounds like you.

---

## Slide 6.4 — Calendar & Scheduling

**On slide:**
**Google Calendar MCP + Claude:**
- Check your schedule: "Am I free Thursday afternoon?"
- Create events: "Schedule a lab meeting for next Tuesday 2pm, invite [names]"
- Find meeting times: "When are all 5 of us free next week?"
- Summarize your week: "What does my week look like?"

---

## Slide 6.5 — LinkedIn & Professional Networking

**On slide:**
**Using AI for professional presence:**
- Draft posts about your research (plain language summaries)
- Comment meaningfully on others' posts
- Write connection messages that aren't generic
- Prepare for networking events with research on attendees

**Prompt template:**
"I just published a paper on [topic]. Write a LinkedIn post that explains the key finding in plain language for a general engineering audience. Keep it under 200 words, conversational, with one key takeaway."

---

## Slide 6.6 — Google Drive & Document Management

**On slide:**
**Google Drive MCP + Claude:**
- Search across all your files: "Find the presentation I made about Manning's equation"
- Summarize documents: "What are the key points in this report?"
- Cross-reference: "Compare the methodology sections of these two proposals"

**WordPress MCP:**
- If you have a research blog/website
- Publish posts, manage content

---

## Slide 6.7 — Go Explore This Week

**On slide:**
1. ☐ Set up Gmail MCP and try: "Summarize my unread emails from this week"
2. ☐ Set up Calendar MCP and try: "What's my schedule for next week?"
3. ☐ Draft a LinkedIn post about your current research
4. ☐ Use Drive MCP to find a specific document
5. ☐ Automate one repetitive task you do every week

**Next week: Session 7 — Cutting Edge Keywords (final session!)**

---

# ═══════════════════════════════════════════════
# SESSION 7: Cutting Edge Keywords
# ═══════════════════════════════════════════════

**Goal:** Give them the vocabulary to stay current. Keywords + short explanations → they go explore.
**Duration:** ~60 min

---

## Slide 7.1 — Title Slide

- AI FRIDAYS — Session 7 (Final!)
- Cutting Edge Keywords
- "Everything you need to know to keep learning on your own"

---

## Slide 7.2 — The Externalization Framework

**On slide:**
`[FIGURE: "Externalization as the organizing principle" — Figure 1 from Zhou et al., 2026, p.4, showing the full framework: human cognitive externalization (thought → language → writing → printing → computing) paralleled with LLM agent externalization (weights → memory/skill/protocol → harness)]`

**The big picture (Zhou et al., 2026):**

Agent capability is moving outward from the model:
1. **Weights era** (2022-23): Better model = better agent
2. **Context era** (2023-24): Better prompt = better agent
3. **Harness era** (2025-26): Better infrastructure = better agent

**Three forms of externalization:**
- **Memory** externalizes state across time
- **Skills** externalize procedural expertise
- **Protocols** externalize interaction structure
- **Harness** = the runtime that coordinates all three

**Speaker notes:**
This framework from the Externalization paper is the most useful mental model I've seen for understanding where AI is going. The key insight: the model itself matters less and less. What matters is the infrastructure around it.

Think of it like a surgeon. A brilliant surgeon is necessary but not sufficient. You also need the operating room, the instruments, the protocols, the support team, the patient records. The same surgeon with better infrastructure produces better outcomes — that's exactly what's happening with AI agents.

**References:**
- Zhou, C., et al. (2026). "Externalization in LLM Agents." arXiv:2604.08224v1.

---

## Slide 7.3 — Keywords: Multi-Agent Systems

**On slide:**
**Multi-Agent Systems — Multiple AI agents collaborating on a task**

| Framework | By | What it does |
|-----------|----|-------------|
| **CrewAI** | Community | Role-based agent teams (researcher, writer, reviewer) |
| **AutoGen** | Microsoft | Multi-agent conversation framework |
| **LangGraph** | LangChain | Agent workflows as graphs |
| **MetaGPT** | Research | Software engineering agent team |
| **OpenHands** | Community | Open platform for AI software agents |

**Water engineering application:**
Imagine: Data Agent (downloads EA gauge data) → Analysis Agent (runs flood frequency analysis) → Visualization Agent (creates plots) → Report Agent (writes summary) → all coordinated automatically.

**Speaker notes:**
Multi-agent is where the field is heading. Instead of one AI doing everything, you have specialized agents that collaborate. CrewAI is the easiest to try — you define agent roles and tasks, and they work together.

**References:**
- CrewAI. https://github.com/crewAIInc/crewAI
- Wu, Q., et al. (2023). "AutoGen." arXiv:2308.08155.
- LangChain. LangGraph. https://github.com/langchain-ai/langgraph
- Wang, X., et al. (2024). OpenHands. https://github.com/All-Hands-AI/OpenHands

---

## Slide 7.4 — Keywords: Emerging Concepts

**On slide:**

| Keyword | What it is | Why it matters |
|---------|-----------|---------------|
| **Cowork** | Anthropic's desktop automation tool | Non-developers can automate file/task management |
| **Claude in Chrome** | Anthropic's browsing agent | AI that can browse the web for you |
| **Claude in Excel** | Spreadsheet agent | AI inside your spreadsheets |
| **Computer Use** | AI that controls your screen | Click, type, navigate — like a human |
| **Deep Research** | Multi-step research agents | Hours of research in minutes |
| **Vibe Coding** | Writing code through conversation | Describe what you want → get code |
| **Context Engineering** | Managing the model's entire input | Beyond prompt engineering |
| **Harness Engineering** | Designing the agent's environment | The new frontier of AI engineering |

---

## Slide 7.5 — Keywords: Open-Source Ecosystem

**On slide:**

| Tool/Project | What it is |
|-------------|-----------|
| **Ollama** | Run open-source models locally |
| **LM Studio** | Desktop app for local model inference |
| **HuggingFace** | The GitHub of AI models |
| **vLLM** | High-performance model serving |
| **LiteLLM** | Unified API for 100+ LLM providers |
| **OpenRouter** | Model aggregator — one API, 300+ models |

---

## Slide 7.6 — Keywords: Research-Specific

**On slide:**

| Concept | What it is |
|---------|-----------|
| **GraphRAG** | RAG with knowledge graph structure for multi-hop queries |
| **Contextual Retrieval** | Anthropic's enhanced RAG with context-aware chunking |
| **Agentic RAG** | RAG where the agent decides what to retrieve and when |
| **Fine-tuning** | Training a model on your specific data |
| **LoRA / QLoRA** | Efficient fine-tuning methods (low-rank adaptation) |
| **Embeddings** | Vector representations of text for similarity search |
| **Structured Output** | Forcing models to output valid JSON/XML |

---

## Slide 7.7 — What to Watch in 2026-2027

**On slide:**
**Trends to track:**
1. **Self-evolving harnesses** — Agents that improve their own infrastructure
2. **Shared agent infrastructure** — Common memory, skills, and protocols across agents
3. **Embodied agents** — LLMs controlling robots and physical systems
4. **Agent marketplaces** — Buying/selling agent capabilities
5. **Agent governance** — How do you audit and control what agents do?

**The Externalization paper's key prediction:**
"Progress in agents will come from the co-evolution of models and external infrastructure rather than from either in isolation."

**Speaker notes:**
The most important thing I can leave you with: the field moves fast, but the fundamentals we covered in these 7 sessions — tokens, context, prompting, MCP, agents, memory — those are the foundation. New tools will come and go, but these concepts are stable.

Stay current by: following AI researchers on Twitter/X, reading Anthropic's blog, checking HuggingFace trending, and just using the tools regularly.

**References:**
- Zhou, C., et al. (2026). Section 8, "Future Discussion." arXiv:2604.08224v1.

---

## Slide 7.8 — Where to Keep Learning

**On slide:**
**Resources:**
- **Anthropic Docs:** https://docs.anthropic.com
- **Claude Cookbook:** https://github.com/anthropics/claude-cookbooks
- **Anthropic Academy:** https://www.anthropic.com/learn/build-with-claude
- **MCP Spec:** https://modelcontextprotocol.io/
- **A2A Spec:** https://google.github.io/A2A/
- **OpenRouter:** https://openrouter.ai/
- **HuggingFace:** https://huggingface.co/
- **Papers With Code:** https://paperswithcode.com/
- **AI News:** follow @AnthropicAI, @GoogleAI, @OpenAI on Twitter/X
- **This project's Claude instance** — I'm always here to help!

---

## Slide 7.9 — Closing

**On slide:**
**AI Fridays — What We Covered:**

| Session | Core Concept |
|---------|-------------|
| 1. Foundations | Tokens, context, weights, prompting |
| 2. MCP + Skills | AI connected to your tools |
| 3. Agents + A2A | AI that plans and acts |
| 4. Coding | AI writes your code |
| 5. Research | AI augments your scholarship |
| 6. Daily Life | AI handles your admin |
| 7. Cutting Edge | Vocabulary to keep learning |

**The framework: Weights → Context → Harness**
**Your job: Go build.**

---

# ═══════════════════════════════════════════════
# MASTER REFERENCE LIST
# ═══════════════════════════════════════════════

## Academic Papers
1. Zhou, C., et al. (2026). "Externalization in LLM Agents: A Unified Review of Memory, Skills, Protocols and Harness Engineering." arXiv:2604.08224v1. [cs.SE] 9 Apr 2026.
2. Brown, T., et al. (2020). "Language models are few-shot learners." NeurIPS 2020.
3. Wei, J., et al. (2022). "Chain-of-thought prompting elicits reasoning in large language models." NeurIPS 2022.
4. Yao, S., et al. (2023). "ReAct: Synergizing reasoning and acting in language models." arXiv:2210.03629.
5. Lewis, P., et al. (2020). "Retrieval-augmented generation for knowledge-intensive NLP tasks." NeurIPS 2020.
6. Liu, N.F., et al. (2024). "Lost in the middle: How language models use long contexts." TACL, 12:157-173.
7. Schick, T., et al. (2023). "Toolformer: Language models can teach themselves to use tools." NeurIPS 2023.
8. Packer, C., et al. (2023). "MemGPT: Towards LLMs as Operating Systems." arXiv:2310.08560.
9. Chhikara, P., et al. (2025). "Mem0: Building production-ready AI agents with scalable long-term memory." arXiv:2504.19413.
10. DeepSeek-AI (2025). "DeepSeek-V3 Technical Report." arXiv:2412.19437.
11. Qwen Team (2025). "Qwen2.5 Technical Report." arXiv:2412.15115.
12. Kaplan, J., et al. (2020). "Scaling laws for neural language models." arXiv:2001.08361.
13. OpenAI (2023). "GPT-4 Technical Report." arXiv:2303.08774.
14. Wang, G., et al. (2023). "Voyager: An Open-Ended Embodied Agent with LLMs." arXiv:2305.16291.
15. Sumers, T.R., et al. (2024). "Cognitive Architectures for Language Agents." TMLR.
16. Ehtesham, A., et al. (2025). "A survey of agent interoperability protocols." arXiv:2505.02279.
17. Gao, Y., et al. (2024). "Retrieval-augmented generation for LLMs: A survey." arXiv:2312.10997.
18. Edge, D., et al. (2024). "From local to global: A graph RAG approach." arXiv:2404.16130.
19. Hou, X., et al. (2025). "MCP: Landscape, Security Threats, and Future Research Directions."
20. Xu, R. & Yan, Y. (2026). "Agent Skills for LLMs." arXiv:2602.12430.
21. Ling, G., et al. (2026). "Agent Skills: A Data-Driven Analysis." arXiv:2602.08004.
22. Yang, Y., et al. (2025). "A Survey of AI Agent Protocols." arXiv:2504.16736.
23. Liu, Y., et al. (2026). "Agent Skills in the Wild: Security Vulnerabilities at Scale." arXiv:2601.10338.
24. Wu, Q., et al. (2023). "AutoGen." arXiv:2308.08155.

## Blog Posts & Threads
25. Pachaar, A. (2026). "Build Agents that never forget." Twitter/X thread, Apr 13. https://x.com/akshay_pachaar/status/2043745099792953508
26. Weng, L. (2023). "LLM Powered Autonomous Agents." https://lilianweng.github.io/posts/2023-06-23-agent/
27. McKerchar, R. (2026). "The OpenClaw Experiment: A Warning." Sophos Blog.

## Tools & Documentation
28. Anthropic. Model Context Protocol. https://modelcontextprotocol.io/
29. Anthropic. Claude Code Documentation. https://docs.anthropic.com/en/docs/claude-code
30. Anthropic. "Prompting Best Practices." https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices
31. Anthropic. Claude Cookbook. https://github.com/anthropics/claude-cookbooks
32. Anthropic. "Contextual Retrieval." https://www.anthropic.com/news/contextual-retrieval
33. Google. A2A Protocol. https://google.github.io/A2A/
34. IBM Research. Agent Communication Protocol. https://research.ibm.com/blog/agent-communication-protocol-ai
35. CopilotKit. AG-UI Protocol. https://github.com/ag-ui-protocol/ag-ui
36. OpenRouter. https://openrouter.ai/
37. Cognee. https://github.com/topoteretes/cognee
38. CrewAI. https://github.com/crewAIInc/crewAI
39. LangGraph. https://github.com/langchain-ai/langgraph
40. OpenHands. https://github.com/All-Hands-AI/OpenHands
41. Aider. https://github.com/paul-gauthier/aider
42. MCP Server Registry. https://github.com/modelcontextprotocol/servers
43. HashiCorp Agent Skills. https://www.hashicorp.com/en/blog/introducing-hashicorp-agent-skills

## Model References
44. Anthropic. Claude model family. https://docs.anthropic.com/en/docs/about-claude/models
45. OpenAI. GPT-4.1. https://platform.openai.com/docs/models
46. Google. Gemini 2.5 Pro. https://ai.google.dev/gemini-api/docs/models
47. Meta. Llama 4. https://github.com/meta-llama/llama4

---

# FIGURES INDEX (for manual insertion)

| Slide | Figure Description | Source | Page |
|-------|-------------------|--------|------|
| 1.3 | Community theme evolution (Weights → Context → Harness stacked timeline) | Zhou et al. 2026, Fig 2 | p.7 |
| 1.10 | "More tokens isn't more memory" — context budget + lost-in-the-middle | Pachaar 2026 | p.7 (bottom) |
| 2.3 | Protocol evolution (isolated → API → standardized → agentic web) | Zhou et al. 2026, Fig 6 | p.25 (top) |
| 2.6 | Skills lifecycle (Acquisition → Artifact → Pipeline → Runtime) | Zhou et al. 2026, Fig 5 | p.16 |
| 3.2 | Externalization architecture (Harness + Memory + Skills + Protocols) | Zhou et al. 2026, Fig 3 | p.9 |
| 3.3 | Agent memory types (Sensory → Working → Long-term with subtypes) | Pachaar 2026 | p.8 (bottom) |
| 3.4a | Capability matrix (Python list → Markdown → Vector → What you need) | Pachaar 2026 | p.9 (bottom table) |
| 3.4b | Graph view vs Vector view (connected reasoning vs isolated points) | Pachaar 2026 | p.9 (top) |
| 3.9 | The harness as cognitive environment (6 dimensions around Foundation Model) | Zhou et al. 2026, Fig 7 | p.30 |
| 7.2 | Externalization organizing principle (full framework with literature landscape) | Zhou et al. 2026, Fig 1 | p.4 |
