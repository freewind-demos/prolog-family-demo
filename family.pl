% Prolog 家族关系演示
% 这是一个经典的 Prolog 示例，展示如何用逻辑规则描述家族关系

:- initialization(main).

% 事实：定义家庭成员和他们的父母关系
father(tom, bob).
father(tom, alice).
father(bob, charlie).
father(bob, david).
father(david, emily).

mother(susan, bob).
mother(susan, alice).
mother(lucy, charlie).
mother(lucy, david).
mother(emma, emily).

% 规则：定义其他家庭关系
parent(X, Y) :- father(X, Y).
parent(X, Y) :- mother(X, Y).

grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

brother(X, Y) :- father(Z, X), father(Z, Y), X \= Y.
brother(X, Y) :- mother(Z, X), mother(Z, Y), X \= Y.

ancestor(X, Y) :- parent(X, Y).
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).

% 主程序：测试各种查询
main :-
    % 查询1：谁是 Tom 的孩子？
    write('Tom 的孩子们: '), findall(Child, father(tom, Child), Children), write(Children), nl,

    % 查询2：谁是 Bob 的父母？
    write('Bob 的父母: '), findall(Parent, parent(Parent, bob), Parents), write(Parents), nl,

    % 查询3：谁是 Charlie 的祖父母？
    write('Charlie 的祖父母: '), findall(GP, grandparent(GP, charlie), GPs), write(GPs), nl,

    % 查询4：Alice 和 Bob 是兄弟/姐妹吗？
    write('Alice 和 Bob 是兄弟姐妹吗？'), nl,
    (sibling(alice, bob) -> write('是') ; write('否')), nl,

    % 查询5：谁是 Emily 的祖先？
    write('Emily 的祖先: '), findall(Anc, ancestor(Anc, emily), Ancestors), write(Ancestors), nl,

    halt.
