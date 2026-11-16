import random

# Get user to input how many random numbers they want

number_count = int(input("How many random numbers do you want?: "))

# Generate this many random numbers

random_numbers = []

for i in range(0, number_count):
    random_numbers.append(random.randint(0, 100))

# Write the random numbers to a file named random.txt, one number per line

with open("random.txt", "w") as file:

    for i in random_numbers:
        file.write(f"{i}\n")