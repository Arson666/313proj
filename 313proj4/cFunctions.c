//Anna downey
//adowney1
//This is called when the user wants to read in a new message
//It should validate the user’s input using the criteria mentioned above
//The string the user enters could be any size so you need to account for this
//Displays the current strings in the array
//Used to decrypt a string of the user's choice. The decryption does not store changes to the string but simply displays them.

#include <stdio.h>
#include <stdlib.h>

void display(char* mess[]) {
    for (int i = 0; i < 10; i++) {
        printf("Message[%d]: %s\n", i, mess[i]);
    }
}

int read(char* mess[], int ori, int current) {
    printf("Enter new message: ");
    int buffer = 256;
    int position = 0;
    int validString;
    char* userInput = malloc(sizeof(char) * buffer);
    int ch;
    int x = 1;
    int incrementedOnce = 0;

    while (x == 1) {
        ch = fgetc(stdin);
        switch (ch) {
        case EOF:
        case '\n':
            if (incrementedOnce > 0 &&
                (userInput[position - 1] == '.' || userInput[position - 1] == '!' || userInput[position - 1] == '?')) {
                validString = 1;
            }
            else {
                validString = 0;
            }
            userInput[position] = '\0';
            x = 0;
            break;
        default:
            userInput[position] = ch;
            break;
        }
        position++;
        if (position >= buffer) {
            buffer += 256;
            userInput = realloc(userInput, buffer);
        }
        if (incrementedOnce == 0) {
            incrementedOnce = 1;
        }
    }

    if (validString == 1) {
        switch (ori) {
        case 0:
            free(mess[current - 1]);
            mess[current - 1] = userInput;
            break;
        default:
            mess[current - 1] = userInput;
            break;
        }
        return 1;
    }
    else {
        printf("Invalid message, keeping the current one.\n");
        free(userInput);
        return 0;
    }
}

int zed(int* mess, int size) {
    for (int i = 0; i < size; i++) {
        if (mess[i] != 0) {
            return 0;
        }
    }
    return 1;
}

int sizeStr(char* str) {
    int counter = 0;
    while (str[counter] != '\0') {
        counter++;
    }
    return counter + 1;
}

void print(char* str, char com, char change) {
    int size = sizeStr(str);
    char sCopy[size];
    int diff;

    switch (com) {
    case 'A' ... 'Z':
        diff = (com - 'A') - (change - 'a');
        break;
    default:
        diff = (com - 'a') - (change - 'a');
        break;
    }

    if (diff < 0) {
        diff -= 26;
        diff = abs(diff);
    }
    else {
        diff = 26 - diff;
    }

    for (int i = 0; i < size; i++) {
        sCopy[i] = str[i];
    }

    for (int i = 0; i < size; i++) {
        switch (sCopy[i]) {
        case 'A' ... 'Z':
            sCopy[i] = ((sCopy[i] - 'A') + diff) % 26 + 'A';
            break;
        case 'a' ... 'z':
            sCopy[i] = ((sCopy[i] - 'a') + diff) % 26 + 'a';
            break;
        default:
            break;
        }
    }

    printf("%s\n", sCopy);
}

int getMaxIndex(int* mess, int size) {
    int max = 0;
    if (size < 1) {
        return 0;
    }

    for (int i = 0; i < size; i++) {
        if (mess[i] > mess[max]) {
            max = i;
        }
    }
    return max;
}

void decrypt(char* str) {
    int index = 0;
    int hold = 0;
    char* ch;
    int* occur;

    if (str[0] != '\0') {
        int here;
        char t;
        for (int i = 0; str[i] != '\0'; i++) {
            here = 0;
            switch (str[i]) {
            case 'A' ... 'Z':
            case 'a' ... 'z':
                t = str[i];
                if (t < 'a') {
                    t += 'a' - 'A';
                }
                for (int j = 0; j < hold && here == 0; j++) {
                    if (ch[j] == t) {
                        occur[j]++;
                        here = 1;
                    }
                }
                break;
            default:
                here = 1;
                break;
            }
            if (here == 0) {
                switch (hold) {
                case 0:
                    hold += 1;
                    ch = malloc(sizeof(char) * hold);
                    occur = malloc(sizeof(int) * hold);
                    ch[hold - 1] = t;
                    occur[hold - 1] = 1;
                    break;
                default:
                    hold += 1;
                    ch = realloc(ch, sizeof(char) * hold);
                    occur = realloc(occur, sizeof(int) * hold);
                    ch[hold - 1] = t;
                    occur[hold - 1] = 1;
                    break;
                }
            }
        }
        int max = 0;
        char change[] = { 'e', 't', 'a', 'o', 'i' };
        for (int i = 0; i < 5; i++) {
            if (zed(occur, hold) == 0) {
                max = getMaxIndex(occur, hold);
                char comm = ch[max];
                occur[max] = 0;
                print(str, ch[max], change[i]);
                max = 0;
            }
            else {
                max %= hold;
                print(str, ch[max], change[i]);
                max += 1;
            }
            if (i < 4) {
                printf("OR\n");
            }
        }
    }
    else {
        printf("This string is empty! It has no decryption.\n");
    }
    free(ch);
    free(occur);
}
