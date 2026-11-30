% Each number must move to exactly one cell in a gray area.
{ target(X,Y,XX,YY): area(XX,YY,_) } = 1 :-
    number(X,Y,_).

% A number cannot remain on its starting cell.
:- target(X,Y,X,Y).

% A move must be horizontal or vertical.
:- target(X,Y,XX,YY),
   X != XX,
   Y != YY.

% Every cell along a horizontal or vertical move must belong to the grid.
:- target(X,Y,XX,Y), X < XX, MX=X+1..XX-1, not cell(MX,Y).
:- target(X,Y,XX,Y), XX < X, MX=XX+1..X-1, not cell(MX,Y).
:- target(X,Y,X,YY), Y < YY, MY=Y+1..YY-1, not cell(X,MY).
:- target(X,Y,X,YY), YY < Y, MY=YY+1..Y-1, not cell(X,MY).

% Each gray area needs at least one number.
:- area(_,_,A),
   0 { target(_,_,XX,YY): area(XX,YY,A) } 0.

#show target/4.
