# Job scheduler TODO

Build a local job scheduler in Go. The first demo in 1.3 runs three reminders on a timer. By the end of version 4, you can manage jobs from the terminal. Versions 5 and 6 cover concurrency and recovery.

Keep tests and benchmarks next to the code they cover. Use the examples under each section to check your work.

| Version | Demo |
| --- | --- |
| [1. One-time jobs](#1-one-time-jobs) | Run three reminders in time order, then try adding one during a wait. |
| [2. Binary heap](#2-binary-heap) | Run the same jobs through both queues. Compare their removal order and speed. |
| [3. Priorities and deadlines](#3-priorities-and-deadlines) | Explain why one ready job ran before another. |
| [4. Job management](#4-job-management) | Inspect, cancel, and reschedule jobs by ID. |
| [5. Concurrent workers](#5-concurrent-workers) | Keep two workers busy and show that a third job waits. |
| [6. Recurrence and recovery](#6-recurrence-and-recovery) | Restart the scheduler with a recurring reminder and a pending retry. |

## 1. One-time jobs

### 1.0 Project layout

- [x] 1.0.1 - Set up the Go module and entry point in `go.mod` and `main.go`. Create folders for the scheduler, queue, worker, and store under `internal/`.
- [x] 1.0.2 - Add the [video notes](NOTES.md) and project roadmap.

### 1.1 Jobs and scheduling (`internal/scheduler/`)

- [x] 1.1.1 - Design a `Job` struct that stores a job's ID, reminder message, and earliest start time.
- [ ] 1.1.2 - Build a scheduler that creates jobs. Give it a message and a start time. It should assign a unique ID to each new job and keep that ID for the job's lifetime.
- [ ] 1.1.3 - Validate new reminders. Decide how to handle an empty message, a missing time, and a time in the past. Test each case and make sure rejected reminders leave existing jobs alone.

**Try it.** Create two "Buy groceries" reminders for 5 PM. The messages and times should match, but the IDs should differ. Once jobs can leave the scheduler, check that it never reuses their IDs during the same session.

### 1.2 Pending jobs (`internal/queue/`)

- [ ] 1.2.1 - Build a simple in-memory queue that can add a job, report its size, peek at the next job, and remove it. The earliest start time wins. Pick a consistent way to break ties.
- [ ] 1.2.2 - Connect the scheduler to the queue. It should keep accepted jobs pending and tell you which one is due next without running it.
- [ ] 1.2.3 - Test the queue with no jobs, one job, several jobs submitted out of order, and jobs tied for the same time. Check that peeking leaves the queue intact and that you can reuse it after removing the last job.

**Before optimizing**, write down the cost of adding, peeking, and removing a job. Which operation would you expect to slow down most with 10,000 pending jobs?

### 1.3 Run reminders on a timer (`internal/scheduler/` and `main.go`)

- [ ] 1.3.1 - Make the scheduler run one job at a time. Each reminder should print its message once, at or after its scheduled time. Record its ID and both the scheduled and actual start times.
- [ ] 1.3.2 - Write tests that control the clock and capture which reminders ran. Cover an early check, the exact start time, an overdue job, and a second check after the job has run.
- [ ] 1.3.3 - Replace the starter greeting in `main.go` with the three-reminder demo below. Use one starting time for all three delays and run it with a real clock.

| Submit in this order | Delay | Expected start order |
| --- | --- | --- |
| Send email | 30 seconds | Third |
| Generate report | 10 seconds | Second |
| Clean up files | 5 seconds | First |

The labels are just reminder text. You should see three lines of output, starting with "Clean up files" about five seconds after launch.

### 1.4 Add reminders while the scheduler runs

- [ ] 1.4.1 - Build a terminal session where you can submit a message and delay, list pending reminders with their IDs and times, and quit. Handle spaces in messages and invalid delays without losing the session.
- [ ] 1.4.2 - Let the scheduler wait while idle and respond to new jobs. A reminder due sooner than the one it's waiting for should run first. Quitting should work even if the next job is hours away.
- [ ] 1.4.3 - Test a slow job that keeps the worker busy past another job's start time. Measure how late the second job starts and confirm it still runs once.

**Try it.** Start with an empty queue. Add a reminder due in 30 seconds and then one due in a second. List the queue twice. Both reminders should still run once, with the newer one first.

## 2. Binary heap

### 2.1 Build the heap (`internal/queue/`)

- [ ] 2.1.1 - Draw the three demo jobs as a binary heap. Explain its shape, how each parent compares with its children, and why the root is the job you want next.
- [ ] 2.1.2 - Build your own heap with the same operations and tie-breaking rule as the first queue. Keep the first queue around for comparison.
- [ ] 2.1.3 - Write tests that check the heap's shape and ordering after each insertion and removal. Make sure they catch a broken heap even when the root looks right.

**Cases worth drawing.** Try an empty heap, a single entry, a parent with only one child, and a heap where the earliest job arrives last. Try removing the root when either child could take its place.

### 2.2 Compare the queues

- [ ] 2.2.1 - Run both queues through the same tests and a repeatable mix of random operations. Compare the returned IDs, sizes, and final removal order. Save the smallest failing example if they disagree.
- [ ] 2.2.2 - Switch the scheduler to your heap. Rerun the version 1 tests and demo without changing the expected behavior.
- [ ] 2.2.3 - Benchmark both queues on identical inputs. Time a full fill and drain, then measure each operation separately. Leave out printing, waiting, and running jobs.
- [ ] 2.2.4 - Compare the results with your predictions from 1.2. Explain how tree height affects the cost of restoring heap order, how much memory each queue needs, and when you'd keep the simpler version.

| Jobs | Original queue, median time | Heap, median time | Biggest difference |
| --- | --- | --- | --- |
| 10 | | | |
| 1,000 | | | |
| 10,000 | | | |

### 2.3 Heap problems on LeetCode

- [ ] 2.3.1 - Solve [703. Kth Largest Element in a Stream](https://leetcode.com/problems/kth-largest-element-in-a-stream/) and [215. Kth Largest Element in an Array](https://leetcode.com/problems/kth-largest-element-in-an-array/). How does knowing all the inputs up front change your options?
- [ ] 2.3.2 - Solve [1046. Last Stone Weight](https://leetcode.com/problems/last-stone-weight/). Explain how the removal order differs from the scheduler's and what each operation costs.

## 3. Priorities and deadlines

### 3.1 Choose the next job (`internal/scheduler/`)

- [ ] 3.1.1 - Add a priority and an optional finish deadline to a job. Let users set both in the terminal. Keep the original demo working when neither is supplied.
- [ ] 3.1.2 - Use the three jobs in [NOTES.md](NOTES.md) to design an ordering rule. Decide how to settle conflicting priorities and deadlines, missing deadlines, and exact ties. Turn your predicted order into a test.
- [ ] 3.1.3 - Make the scheduler choose the most urgent job that's ready when the worker becomes free. Let a running job finish even if something more urgent arrives.

**Try it.** Queue an urgent reminder for tomorrow and a normal reminder for now. The normal one should run immediately. Then keep the worker busy until several jobs are ready together and check which one goes next.

### 3.2 Late jobs and fairness

- [ ] 3.2.1 - Record finish times and report missed deadlines separately from job failures. Test a job that starts on time but finishes late, one that finishes exactly on its deadline, and one that's already overdue when the worker becomes free.
- [ ] 3.2.2 - Test a steady stream of urgent work alongside a low-priority job. Could it wait forever? Describe a fairer policy and what it would cost.
- [ ] 3.2.3 - Revisit the queue costs from version 2. Explain how finding the next wake-up time differs from picking the most urgent ready job.

### 3.3 Scheduling problems on LeetCode

- [ ] 3.3.1 - Solve [1834. Single-Threaded CPU](https://leetcode.com/problems/single-threaded-cpu/). Compare its rules for arrival and selection with yours.
- [ ] 3.3.2 - Solve [621. Task Scheduler](https://leetcode.com/problems/task-scheduler/). Explain how a cooldown affects eligibility and give an example where your scheduler would choose incorrectly.

## 4. Job management

### 4.1 Track jobs by ID

- [ ] 4.1.1 - Track each job from submission through completion, failure, or cancellation. Define which state changes are allowed and how long to keep finished jobs.
- [ ] 4.1.2 - Let the user look up a job by ID from the terminal. Show its state, recorded times, and any failure reason. Give a clear response for an unknown ID.
- [ ] 4.1.3 - Run a job that deliberately fails, followed by one that succeeds. Check that the first failure stays visible and the scheduler keeps working.

### 4.2 Cancel and reschedule jobs

- [ ] 4.2.1 - Allow cancellation of a pending job by ID. It should disappear from the pending list, stay visible as canceled, and never start.
- [ ] 4.2.2 - Let the user move a pending job earlier or later without changing its ID, message, priority, or deadline. Apply your rules for past times, deadline conflicts, and ties.
- [ ] 4.2.3 - Handle repeated cancellations and edits to unknown, running, or finished jobs. A rejected edit should leave the original schedule intact.
- [ ] 4.2.4 - Test a mix of edits while the scheduler waits. Check that the pending list, heap, and job records agree. Measure how the cost of lookup, cancellation, and rescheduling changes as the queue grows.

**Try it.** Cancel the only pending job. Add three more. Move the last one to the front and then back again. Wait past both start times and check that the edited job ran once at its final time.

### 4.3 Core project demo

- [ ] 4.3.1 - In a fresh session, schedule three reminders. Move the last one to the earliest time and cancel another. Look up all three IDs afterward. Expect two completions and one cancellation.
- [ ] 4.3.2 - Run the tests for versions 1 through 4. Write a README with setup instructions, a reproducible demo, scheduling rules, and benchmark results.
- [ ] 4.3.3 - Explain the design in two minutes. Include a trade-off you made and a failure your tests catch. Why is finding the next job different from finding a particular ID?

## 5. Concurrent workers

### 5.1 Worker pool (`internal/worker/`)

- [ ] 5.1.1 - Separate the scheduler's job selection from the worker's job execution. A worker should report success or failure and remain available for another job. Repeat the version 4 demo with one worker.
- [ ] 5.1.2 - Make the worker count configurable. Default to one and reject invalid counts. Keep the terminal responsive even when every worker is busy.
- [ ] 5.1.3 - Test the worker limit with two workers and three ready jobs. Hold the first two open, then let one finish. The third job should wait for a free worker and start only once.

### 5.2 Shared state and shutdown

- [ ] 5.2.1 - Decide who can change shared job and queue data. Make sure two workers can't claim the same attempt and that simultaneous results go to the right IDs.
- [ ] 5.2.2 - Test a cancellation or reschedule just before and just after a worker claims a job. Check that the user sees what actually happened.
- [ ] 5.2.3 - Implement shutdown from the terminal. Define what happens to new requests, pending jobs, and running jobs. Test quitting while idle, waiting, or busy, including a second shutdown request.
- [ ] 5.2.4 - Run the concurrency tests repeatedly with Go's race detector. Check for goroutines or timers left behind after repeated starts and stops.

### 5.3 Measure concurrency

- [ ] 5.3.1 - Run the same batch with one, two, and four workers. Record elapsed time and the most jobs running at once. Check that each run stayed within its worker limit.
- [ ] 5.3.2 - Run a slow job alongside a short one. Use the recorded times to explain why jobs can finish in a different order than the scheduler picked them.

## 6. Recurrence and recovery

### 6.1 Recurring reminders

- [ ] 6.1.1 - Let the user schedule a repeating reminder with a first run and a positive interval. Give them a way to see the next run and cancel the whole series.
- [ ] 6.1.2 - Decide whether the interval starts at the scheduled time or the previous finish. Predict the first three starts for a three-second job on a ten-second interval and test them with a controlled clock.
- [ ] 6.1.3 - Define what happens when a run takes longer than its interval, fails, or misses several scheduled times. Test a 15-second job on a ten-second interval alongside a one-time job.

### 6.2 Retries

- [ ] 6.2.1 - Give failed jobs a retry limit and a delay between attempts. Decide which failures qualify, how to count the first attempt, and what to do when another attempt would miss the deadline.
- [ ] 6.2.2 - Show the attempt count, last error, and next retry time. Allow cancellation during the wait and keep workers available for other jobs.
- [ ] 6.2.3 - Test a job that succeeds on its third attempt, one that always fails, and one with retries disabled. Check that retrying a recurring job doesn't create a second series.

### 6.3 Save jobs to disk (`internal/store/`)

- [ ] 6.3.1 - Choose a local storage format. Save enough information to restore pending reminders, recurring schedules, and retry progress. Decide which finished and canceled records to keep.
- [ ] 6.3.2 - Test saving and loading in a temporary location. Compare IDs, messages, scheduled times, priorities, deadlines, and remaining attempts. Include the first launch with no saved data.
- [ ] 6.3.3 - Save edits and outcomes as the scheduler runs. Test simultaneous completions and restart after a cancellation or reschedule. A canceled job should stay canceled and a rescheduled job should keep only its new time.
- [ ] 6.3.4 - Handle an unwritable file, an interrupted save, and damaged data. Report what failed and protect the last usable copy.

### 6.4 Recover after a restart

- [ ] 6.4.1 - Restore pending jobs without reusing IDs. Test a restart before and after a reminder is due, then restart again to check for duplicates.
- [ ] 6.4.2 - Restart after missing several recurring runs and during a retry delay. Check that the schedule follows your missed-run policy and the job keeps its remaining attempts.
- [ ] 6.4.3 - Decide how to recover jobs marked as running when the program stopped. Simulate a crash after a job did its work but before the scheduler saved the result. Which actions are safe to repeat?

### 6.5 Final demo and interview review

- [ ] 6.5.1 - Start with two workers and an empty store. Schedule a one-time reminder, a recurring reminder, and a job that fails once. Cancel a fourth job. Restart while the retry is pending.
- [ ] 6.5.2 - Check that the first reminder ran once, the series continued, the retry succeeded on attempt two, and the canceled job never ran. Stop the series and restart again to check that it stays stopped.
- [ ] 6.5.3 - Run the full test suite with persistence enabled. Update the README with the recovery demo, storage location, and any cases where work might repeat or be lost.
- [ ] 6.5.4 - Explain the final time and space costs of submitting, selecting, canceling, and rescheduling a job. Which costs changed when you replaced the original queue?
- [ ] 6.5.5 - Revisit a problem from 2.3 or 3.3 a week later without notes. Explain the simple approach, the invariant behind your solution, and its time and space costs.
- [ ] 6.5.6 - For a stretch problem, try [295. Find Median from Data Stream](https://leetcode.com/problems/find-median-from-data-stream/). What must stay true after each new value arrives?
