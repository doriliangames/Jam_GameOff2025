// Step Event
image_alpha -= 0.05; // Fade out gradually

if (image_alpha <= 0) 
{
    instance_destroy();
}