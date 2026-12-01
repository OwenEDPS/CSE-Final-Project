import pygame

pygame.init()

screen = pygame.display.set_mode((800, 600))
pygame.display.set_caption("My First Game")
clock = pygame.time.Clock()

square = pygame.Rect(350, 250, 100, 100)  # Initialize the square's position and size

running = True
while running:
    for event in pygame.event.get():
        if event.type == pygame.QUIT:
            running = False

    if pygame.key.get_pressed()[pygame.K_LEFT]:
        square.x -= 5
    if pygame.key.get_pressed()[pygame.K_RIGHT]:
        square.x += 5
    if pygame.key.get_pressed()[pygame.K_UP]:
        square.y -= 5
    if pygame.key.get_pressed()[pygame.K_DOWN]:
        square.y += 5

    screen.fill("lightblue")
    pygame.draw.rect(screen, "red", square)
    pygame.display.flip()
    clock.tick(60)

pygame.quit()