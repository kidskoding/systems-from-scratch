# Build your own Google Maps

## [Video takeaways · 1:54](https://www.youtube.com/watch?v=pDoXRzSDwR0&t=114s)

- Turn real map data into a **graph**. Intersections are nodes and road segments are edges.
- Use **Dijkstra’s algorithm** to find the fastest route home. Then explore **A\*** to see whether a goal-directed search can find it faster.
- Draw the route on a map of a place you know.

## First milestone · Find the fastest route by hand

Suppose a direct road home takes 12 minutes. Going through the park takes 4 minutes to reach the park and another 5 to get home.

- [ ] The two-road route wins at 9 minutes. What should each edge weight represent?
- [ ] If the road from the park to home becomes one-way toward the park, the direct road wins.
- [ ] If neither route is available, the result clearly says home is unreachable.

## Later check · Compare the searches

On the same real map, record the travel time of each route and the number of intersections each search explores. Can A\* find an equally fast route while visiting fewer intersections?
