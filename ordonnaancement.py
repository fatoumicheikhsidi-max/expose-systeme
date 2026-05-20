def srtf(processes):
    n = len(processes)
    remaining = [p[1] for p in processes]
    t = 0
    completed = 0
    waiting_time = [0] * n
    
    while completed < n:
        idx = -1
        min_rem = 9999
        for i in range(n):
            if processes[i][2] <= t and remaining[i] > 0:
                if remaining[i] < min_rem:
                    min_rem = remaining[i]
                    idx = i
        if idx == -1:
            t += 1
            continue
        remaining[idx] -= 1
        t += 1
        if remaining[idx] == 0:
            completed += 1
            waiting_time[idx] = t - processes[idx][2] - processes[idx][1]
    
    print("SRTF:")
    for i in range(n):
        print(processes[i][0], "attente:", waiting_time[i])
    print("Moyenne:", sum(waiting_time)/n)

def round_robin(processes, quantum):
    n = len(processes)
    remaining = [p[1] for p in processes]
    waiting_time = [0] * n
    t = 0
    
    while any(r > 0 for r in remaining):
        for i in range(n):
            if remaining[i] > 0:
                if remaining[i] > quantum:
                    t += quantum
                    remaining[i] -= quantum
                else:
                    t += remaining[i]
                    waiting_time[i] = t - processes[i][1]
                    remaining[i] = 0
    
    print("Round Robin:")
    for i in range(n):
        print(processes[i][0], "attente:", waiting_time[i])
    print("Moyenne:", sum(waiting_time)/n)

processes = [
    ("P1", 6, 0),
    ("P2", 4, 1),
    ("P3", 2, 2),
    ("P4", 8, 3)
]

srtf(processes)
round_robin(processes, quantum=3)