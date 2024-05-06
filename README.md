<a name="readme-top"></a>

# 
02 - Homework - Recursion, gates, and math in Prolog
Due: Fri May 10, 2024 11:59pmDue: Fri May 10, 2024 11:59pm
ungraded
Attempt
Submitted on May 6, 2024 3:33pmSubmitted on May 6, 2024 3:33pm
NEXT UP: Review Feedback
Attempt 1 Score:N/A
Unlimited Attempts Allowed

We'll build on the first homework we will continue using the file we created for the first homework.  One of the important points to remember about Prolog is that it builds a search tree by performing string replacements using the facts and rules we have typed before.
Recursion in Prolog

We'll first add a recursive rule for ancestor, as mentioned in the Prolog Basics paged, linked to in program 1.  Using the language we introduced in homework 1, recall the ":-" symbol equates to the phrase:

                                            is true when                                            is/are true

For ancestors we start with parents as a basis: 

A is the ancestor of B is true when A is the parent of B is/are true

We could then write the rule:

ancestor_of(A,B) :- parentof(A,B).

All we've done is rename the parent_of rule, but how do we get to the next generation (after all your grandparents are also your ancestors).  We note that the parent of an ancestor is also an ancestor.  We can put this into our English expression for ":-" and say:

A is the ancestor of B is true when A is the parent of C and  C is the ancestor of B is/are true

Note that the rule for ancestor_of is used inside the rule for ancestor_of, which leads to recursion.  Now we just need to convert this into Prolog:

ancestor_of(A,B) :- parentof(A,C), ancestor_of(C,B).

Adding a generation counter (math)

The only other thing to add is a "generations" counter.  The first thing to note is that your parents are 1 generation back (which differs from the number of stops on a route, where a direct flight has 0 stops/layovers).  We can make a new rule for ancestor.  NOTE:  The form of the rule is important, we can't have ancestor(A,B) and ancestor(A,B,C).  We'll add a rule ancestor_gen for generations and start with our English phrase again:

A is a G generations ancestor of B is true when A is the parent of B and G is one is/are true

The word "is" is the assignment operator, meaning it is equivalent to "=" in C++ and Java.  Our Prolog for this rule is:

ancestor_gen(A,B,G) :- parentof(A,B), G is 1.

Now we need to make sure that we use a different "variable" name for our recursive call (one variable can't have two different values, and we have to remember that everything on the right hand side of the ":-" must be true.  Using our recursive rule above, we need to add a way to increase the generation, because our English phrase is:

A is a G generations ancestor of B is true when

A is a parent of C and C is an F generations ancestor of B and G is F + 1 is/are true

I had to break this across two lines.  There are three expressions of the right side off the ":-".   Let's take a look at the Prolog for this...

ancestor_gen(A,B,G) :- parentof(A,C), ancestor_gen(C,B,F), G is F + 1.

You should have something like the following in your code:

Image of the added lines as of Prolog listed above.

Try the following queries with your code:

ancestor_of(harry, mary). 

ancestor_gen(harry, john, Generations).

ancestor_gen(bob, Descendants, Generations).

You should see something like:

This image shows the output of the queries. First query returns true, second returns three generations, and the third query results in five descendants from 1 to 4 generations removed.

Gates in Prolog

Implementing a logic gate in Prolog is... wait for it... easy peasy.    Just add this section to the same file, only one file to turn in.

A gate is implemented by naming it (NOTE:  some logic functions are RESERVED WORDS and their names can't be used as our names...).  Draw out the truth table, and have one fact for each line of the truth table, with the inputs and the output for each value input.

For example give the logic for "mygate" with the truth table:
x 	y 	z 	mygate
0 	0 	0 	1
0 	0 	1 	1
0 	1 	0 	0
0 	1 	1 	0
1 	0 	0 	1
1 	0 	1 	1
1 	1 	0 	0
1 	1 	1 	1

This would in the following facts for mygate:

mygate(0,0,0,1).
mygate(0,0,1,1).
mygate(0,1,0,0).
mygate(0,1,1,0).
mygate(1,0,0,1).
mygate(1,0,1,0).
mygate(1,1,0,1).
mygate(1,1,1,1).

After defining all possible inputs for all of our gate type (and gates, or gate, not gates, etc.) we can combine them in a circuit which is implemented with a rule.  Each input is given a variable name in the rule and each internal connection between gates is also given a variable name.  Using the following as an example:

 

X and Y are inputs to an XOR gate, the output goes to a second XOR gate with Z as the other input. Both XOR gates are input into a NAND gate with output F.

First we need to create the facts for out gate types, XOR and NAND.  Making sure we don't use any reserved words...

myxor(0,0,0).
myxor(0,1,1).
myxor(1,0,1).
myxor(1,1,0).

and

mynand(0,0,1).
mynand(0,1,1).
mynand(1,0,1).
mynand(1,1,0).

We would then need to provide names for all of the internal connections to make a circuit.  Any line, regardless of now many things it is connected to, will have the same value and therefore the same name.  This example circuit has two internal connections (i.e., the output of the two XOR gates) so we will use two names.

I'll use the names as identified in the following diagram, T1, and T2.

The same logic diagram with the output of the first XOR gate labeled T1 and the output of second labeled T2.

The right hand side of the circuit rule is just each gate with its variable names all separated by commas.

mycircuit(X,Y,Z,F) :- myxor(X,Y,T1), myxor(T1,Z,T2), mynand(T1,T2,F).

NOTE:  all of them are variables!!

Add these facts and rules to your file and run the query:

my(X,Y,Z, 1).

You will notice that the output is kind of strange looking, but the answers are correct.

?- mycircuit(X,Y,Z,1).
X = Y, Y = Z, Z = 0 ;
X = Y, Y = 0,
Z = 1 ;
X = 0,
Y = Z, Z = 1 ;
X = Z, Z = 1,
Y = 0 ;
X = Y, Y = 1,
Z = 0 ;
X = Y, Y = Z, Z = 1.

?- 

You can also add some write statements to produce output that might be easier to understand, though it might still be interspersed with the native query output.  The following uses write as a means of printing out the X, Y, Z, and F values.

mycircuit(X,Y,Z,F) :- myxor(X,Y,T1), myxor(T1,Z,T2), mynand(T1,T2,F),
    write(X),write(' '),write( Y),write(' '),write(Z),write(' '),write(F),write('\n').

The output is:

?- mycircuit(X,Y,Z,1).
0 0 0 1
X = Y, Y = Z, Z = 0 ;
0 0 1 1
X = Y, Y = 0,
Z = 1 ;
0 1 1 1
X = 0,
Y = Z, Z = 1 ;
1 0 1 1
X = Z, Z = 1,
Y = 0 ;
1 1 0 1
X = Y, Y = 1,
Z = 0 ;
1 1 1 1
X = Y, Y = Z, Z = 1.

?- 

Please turn in your commented Prolog file.


== We're Using GitHub Under Protest ==

This project is currently hosted on GitHub.  This is not ideal; GitHub is a
proprietary, trade-secret system that is not Free and Open Souce Software
(FOSS).  We are deeply concerned about using a proprietary system like GitHub
to develop our FOSS project. I have a [website](https://bellKevin.me) where the
project contributors are actively discussing how we can move away from GitHub
in the long term.  We urge you to read about the [Give up GitHub](https://GiveUpGitHub.org) campaign 
from [the Software Freedom Conservancy](https://sfconservancy.org) to understand some of the reasons why GitHub is not 
a good place to host FOSS projects.

If you are a contributor who personally has already quit using GitHub, please
email me at **bellKevin@pm.me** for how to send us contributions without
using GitHub directly.

Any use of this project's code by GitHub Copilot, past or present, is done
without our permission.  We do not consent to GitHub's use of this project's
code in Copilot.

![Logo of the GiveUpGitHub campaign](https://sfconservancy.org/img/GiveUpGitHub.png)

<p align="right">(<a href="#readme-top">back to top</a>)</p>
