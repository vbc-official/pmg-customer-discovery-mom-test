# Conducting Unbiased Customer Discovery Interviews Using The Mom Test (Phỏng vấn khám phá khách hàng không thiên lệch theo phương pháp The Mom Test)

> **Category / Danh mục:** Product Management & Agile | **Repository:** `vbc-official/pmg-customer-discovery-mom-test` | **License:** MIT

- **EN:** Plans and synthesizes customer discovery interviews using The Mom Test principles - focusing on past behaviors, concrete workflows, and real commitments rather than hypothetical opinions or leading feature pitches.
- **VI:** **Phỏng vấn khám phá khách hàng không thiên lệch theo phương pháp The Mom Test** - Lập kế hoạch và tổng hợp phỏng vấn khách hàng theo nguyên tắc The Mom Test, tập trung vào hành vi quá khứ, quy trình thực tế và cam kết cụ thể thay vì câu hỏi giả định hay chào mời tính năng.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Conducting Unbiased Customer Discovery Interviews Using The Mom Test** (**Phỏng vấn khám phá khách hàng không thiên lệch theo phương pháp The Mom Test**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Validating whether a perceived customer pain point is severe and frequent enough to build a solution.
- Preparing an interview script before talking to prospects, churned users, or power users.
- Auditing past interview notes that produced suspiciously polite 'looks great!' feedback.
- Training product managers, founders, or designers to run unbiased qualitative discovery.

**Sample Prompts (EN / VI):**
- *"Use `pmg-customer-discovery-mom-test` to execute Conducting Unbiased Customer Discovery Interviews Using The Mom Test for my current project."*
- *"Áp dụng skill `pmg-customer-discovery-mom-test` (Phỏng vấn khám phá khách hàng không thiên lệch theo phương pháp The Mom Test) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Conducting Unbiased Customer Discovery Interviews Using The Mom Test."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Talk about the customer's life and past actions, never your product idea or future hypotheticals.
- Ask about specific recent occurrences ('Tell me about the last time...') instead of general habits ('Do you usually...').
- Talk less and listen more: let awkward silences prompt the interviewee to reveal real workarounds.
- End conversations with concrete commitments (time, reputation, money, or data) rather than compliments.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Riskiest Assumption to Test** | The core hypothesis about user pain, frequency, or willingness to switch that could invalidate the initiative. |
| **Target Participant Profile** | Specific role, company size, or usage behavior of interviewees to recruit. |
| **Current Product Context** | Brief summary of what exists today or what problem domain is being explored (kept hidden during early questions). |
| **Decision Threshold** | What signal would confirm or falsify the hypothesis after 5 to 10 interviews. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Riskiest Assumption to Test": "<The core hypothesis about user pain, frequency, >",
  "Target Participant Profile": "<Specific role, company size, or usage behavior o>",
  "Current Product Context": "<Brief summary of what exists today or what probl>",
  "Decision Threshold": "<What signal would confirm or falsify the hypothe>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Identify the 3 Riskiest Assumptions
  - List the biggest unknowns about the problem (frequency, severity, current workaround, budget owner).
  - Convert each unknown into a non-leading, past-behavior question.

### Step 2: Build a Mom-Test Interview Guide
  - Draft 5 to 7 open-ended prompts anchored in recent events (e.g., 'Walk me through the last time you did X').
  - Add follow-up probes: 'What did you try before that?', 'How much time/money did that cost?', 'What happens if you ignore it?'

### Step 3: Run the Interview Without Pitching
  - Hold back your solution idea for at least the first 75% of the call so you do not bias their story.
  - Deflect compliments ('I love that idea') by asking 'Why would that matter in your workflow last week?'

### Step 4: Test Commitment Before Closing
  - If exploring a new capability, ask for a real commitment: intro to a decision maker, sharing sample data, or a paid pilot.
  - Note polite brush-offs ('Keep me posted when it launches') as zero-signal non-commitments.

### Step 5: Synthesize Facts Over Opinions
  - Tag notes into Facts (observed behaviors, tools, costs), Emotions (frustration, urgency), and Commitments.
  - Summarize patterns across 5+ interviews and decide whether to proceed, pivot the problem, or kill the idea.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Banned Questions List: Never ask 'Would you use X?', 'How much would you pay for Y?', or 'Do you think Z is a good idea?'
- The 80/20 Listening Rule: The interviewee should speak for at least 80% of the session.
- Workaround Test: If a user has built zero workarounds (spreadsheets, scripts, manual reminders), the pain is rarely urgent enough to buy.
- Minimum Sample: Conduct at least 5 interviews per target segment before drawing directional conclusions.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Pitching a mockup in minute 2 and mistaking polite praise for product-market validation.
- [!] Asking leading questions like 'Wouldn't it be easier if this automated your report?'
- [!] Treating feature requests literally ('Add a PDF export') without uncovering the underlying job ('My VP needs to read it offline').
- [!] Interviewing friends or friendly power users instead of actual target buyers or churned accounts.

### Verification Checklist
- [ ] Mom-Test compliant interview script with opening context, past-behavior prompts, and commitment asks.
- [ ] Banned-question check confirming zero hypothetical or leading prompts.
- [ ] Structured interview synthesis matrix separating observed facts, workarounds, and commitments.
- [ ] Go / Pivot / Kill recommendation tied to the initial riskiest assumptions.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/pmg-customer-discovery-mom-test.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\pmg-customer-discovery-mom-test` (Windows) or `~/.gemini/config/plugins/pmg-customer-discovery-mom-test` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/pmg-customer-discovery-mom-test/` into `.agents/skills/pmg-customer-discovery-mom-test` or `.claude/skills/pmg-customer-discovery-mom-test`.

### Repository Layout / Cấu trúc tệp
```text
pmg-customer-discovery-mom-test/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/pmg-customer-discovery-mom-test/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
