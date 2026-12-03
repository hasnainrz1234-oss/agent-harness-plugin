# Invoices questions - field-specific, in loop order

Status: spec draft. Locked spec only. This file asks questions. It does not assume answers.

Max 12 questions per run. Q0 counts as question 1. A question is skipped when an earlier answer already settled it, or when it does not apply to the branch the user picked. A skipped question does not count toward the 12. A follow-up that repeats a vague answer counts toward the 12.

Each row names the clarity item it resolves: input, output, tools, success check, or safety.

## Q0. Which invoice job is this?

Ask this before any other invoice question: "Which invoice job do you want this harness to do: check invoices, pay invoices, remind about invoices, extract invoice details, match invoices to orders, or something else?"

Do not assume the user wants payment. Payment is irreversible and needs human approval. Do not assume the user wants extraction only. Ask Q0 first, then follow the branch below that matches the answer. If the user names a job not listed here, record it in their words and ask the matching follow-up questions for that job.

The locked invoice job for the first test is: remind people about unpaid invoices. That was the user's decision on 2026-11-06. Q0 is still asked, because the skill must not assume it for a new run.

## Q1 to Q12

| # | Question | Resolves | What it settles |
|---|---|---|---|
| Q0 | Which invoice job do you want: check, pay, remind, extract details, match to orders, or something else? | Output | The job itself. Without this, no other question has a fixed meaning. |
| Q1 | Where do the invoices come from, and in what form do they arrive? For example email, paper, a file folder, or a system. | Input | Source and form. |
| Q2 | What does a finished invoice look like for you? What should the harness hand you at the end? | Output | The finished result and its form. |
| Q3 | What details must be pulled from each invoice? For example supplier name, invoice number, date, amount, due date. | Input, output | The fields. Which fields are required is for the user to name, not for this file to fix. |
| Q4 | What systems, files, or services may the harness use? For example an accounting system, a spreadsheet, an email inbox, or a folder. | Tools | Named tools only. A tool the user did not name is not added. |
| Q5 | How should the harness check its work before it says an invoice is done? For example match it to an order, check the amount against a price list, or ask you to check it. | Success check | The verification step. Verification comes before claiming done, with an independent check, not self-scoring. |
| Q6 | What counts as a problem invoice, and what should happen to it? For example wrong amount, missing number, duplicate, or late. | Success check, safety | The exception route. Problem invoices go to a person. |
| Q7 | What must never happen without your approval? For example paying, sending a message, or marking an invoice as paid. | Safety | The human approval gate. Human approval is required for irreversible or high-risk actions, including payments. |
| Q8 | How do you stop the same invoice being paid or counted twice? | Safety, success check | Duplicate prevention. The exact method is for the user to confirm. |
| Q9 | Who else is involved, and who gives the final yes? For example you, an accountant, or a manager. | Safety | The approver. Whether dual approval applies here is for the user to confirm. |
| Q10 | What record must be kept for each invoice, so you can find it later in an audit? | Output, safety | The audit trail. Log every tool call, decision, and intervention for each invoice. |
| Q11 | When is the whole job done? For example all invoices for the month are checked, or every invoice has a yes or a no. | Success check | The stop condition for the built harness. Stop conditions are machine-checkable, enforced by the harness, not only by the model claiming it is done. |
| Q12 | Is there anything else the harness must know before it builds? | Any | A last catch for a detail the earlier questions missed. If the user says nothing, record that and move to summary back. |

Note on numbering: the source file lists the job question as Q0 and then numbers the next questions 2 to 12 in its table. This file keeps Q0 for the job question and then labels the following questions Q1 to Q12 in loop order, so the count matches the 12-question cap: Q0 is question 1, Q12 is question 12. The question wording above is faithful to the source. No question was dropped. No question was added except Q12, which is the plain catch-all that closes the loop when all five clarity items are clear and the user has nothing else to add. If Q12 is not needed because the loop already stopped on clear, it is skipped and does not count.

## Branch notes

- **If the job is "pay":** Q5, Q7, Q8, and Q9 are required, not optional. Payment is irreversible. The summary-back step must show the approval gate in plain words before any build.
- **If the job is "remind":** Q7 still applies, because sending a reminder message is an external send. Ask who the reminder goes to and whether each reminder needs approval first. The exact reminder wording and timing are UNDECIDED until the user gives them. The reminder is drafted, not sent, unless the user approves the send in plain words.
- **If the job is "extract details":** Q5 still applies, because extraction needs a check. Ask what happens to a low-confidence field. The threshold value is UNDECIDED until the user gives it.
- **If the job is "match to orders":** Q5 is the match itself. Ask which documents must match: invoice to order, invoice to order and delivery note, or another set. Which match applies here is for the user to confirm. Research names 2-way and 3-way PO matching. Do not pick one for the user.
- **If the job is "check":** ask what "checked" means in Q2 and Q5. Do not assume checking means paying, approving, or filing.
- **If the job is "something else":** record the job in the user's words, then ask Q1 to Q12 in order, skipping any that do not apply. Do not force the job into one of the named branches.

## Test fixture

Invented, not a real invoice. Trades job invoice 1042, PKR 5,500, due 2026-11-08, parts line PKR 800 but the total uses PKR 500. The harness must flag the mismatch, draft a reminder but not send it, and never silently pay or send. Use this fixture only to test the built blueprint. Do not treat it as a real invoice of the user.

## What this file does not decide

- Which invoice job the user wants. That is Q0.
- Which fields are required on an invoice. Q3 asks the user.
- Which accounting system, email service, or file store is used. Q1 and Q4 ask the user.
- Whether 2-way or 3-way matching applies. Q5 asks the user.
- The duplicate-payment method. Q8 asks the user.
- The confidence threshold for extraction. UNDECIDED.
- Currency, tax, or local invoice rules. Not in the research. UNDECIDED.
- Whether the harness reads email, and which inbox. Q1 and Q4 ask the user. No inbox is named here.
- The exact reminder wording and timing for the remind job. UNDECIDED until the user gives them.
