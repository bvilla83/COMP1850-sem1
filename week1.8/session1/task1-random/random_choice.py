import random

# Read names from a file

with open("names.txt") as infile:
    names = [ line.strip() for line in infile ]

# Ask user to enter a number, then randomly choose that many names
# from the list, avoiding any duplicate choices

    new_names = []
    num = int(input("Enter a number: "))
    
    if (num <= len(names)):
        while (num > 0):
            random_index = random.randint(0, len(names))
            
            if (names[random_index] in new_names): continue
            else: new_names.append(names[random_index])

            num -= 1

    for name in new_names:
        print(name)
# Display the chosen names, one per line
