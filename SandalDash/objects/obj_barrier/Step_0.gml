//y -= barrier_speed;

// Gradually increase speed over time
if (barrier_speed < 6) // Set a maximum speed (e.g., 3)
{
    barrier_speed += 0.005; // Increase speed very slowly each step
}
y -= barrier_speed;
