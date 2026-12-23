# Job scheduler

## [Video takeaways · 2:15](https://www.youtube.com/watch?v=pDoXRzSDwR0&t=135s)

- Jobs arrive with deadlines and priorities. Each time the scheduler can take on work, it needs to pick the most urgent job waiting.
- A **heap** keeps the next candidate at the top of a priority queue, even as new jobs arrive.
- The video’s end goal is to run real jobs on a timer.

## First milestone · Pick the next job

Start with three jobs that are all ready to run. Assume one worker is free at 9:00.

| Job | Deadline | Priority |
| --- | --- | --- |
| Send a reminder | 9:05 | Normal |
| Generate a report | 9:30 | High |
| Back up a file | 9:05 | High |

**Which job goes second?** After the backup, the reminder is due sooner, but the report has higher priority. The video leaves that choice open. Write down your rule for urgency, then predict the order of all three jobs.

### Checks

- [ ] The queue produces the order you predicted, even when jobs arrive in reverse order.
- [ ] A more urgent job arriving before the next pick gets considered immediately.
- [ ] You can explain what happens when two jobs have identical deadlines and priorities, or when the queue is empty.

## Next milestone · Add the timer

Try a reminder that prints a message at a chosen time. A scheduled start tells you when a job becomes eligible. A deadline tells you when it should be finished. Can a high-priority reminder scheduled for later block a job that's ready now?
