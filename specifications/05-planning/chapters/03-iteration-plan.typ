#import "/shared/template.typ": todo

= Iteration Plan

// Purpose: what the current or next iteration commits to (fits sprints,
// WIP-limited Kanban flow, milestone batches, or solo timeboxes).

== Iteration Goal
#todo[State the goal of the current iteration in one sentence.]

== Iteration Backlog
#table(
  columns: (auto, 1fr, auto, auto),
  align: left,
  table.header([*ID*], [*Task*], [*Owner*], [*Estimate*]),
  [], [], [], [],
)
#todo[List the tasks committed for this iteration.]

== Capacity
// Available time or WIP limit for this iteration and the resulting commitment.
#todo[State the capacity and commitment for the iteration.]
