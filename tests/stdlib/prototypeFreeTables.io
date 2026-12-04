// The case tables are built at the first case conversion, so these names must be set before it.
> Object.defineProperty(Object.prototype, 'q', { value: 7, writable: false })
-
> Object.defineProperty(Object.prototype, 'Q', { value: 7, writable: false })
-
> Object.prototype['%'] = '@'
-
> print('aqz'.toUpperCase() + ' ' + 'AQZ'.toLowerCase() + ' ' + '%'.toUpperCase() + ' ' + '%'.toLowerCase())
< AQZ aqz % %
-
> print(/q/i.test('Q') + ' ' + /Q/i.test('q'))
< true true
-
> Object.prototype['!'] = 'X'; Object.prototype['#'] = 5; Object.prototype.z = 'zz'; Object.prototype.a = 'X'
-
> print('!'.toUpperCase() + ' ' + '!'.toLowerCase())
< ! !
-
> print(parseInt('#3'))
< NaN
-
> print(JSON.stringify({ z: 1, y: 2 }, [ 'y' ]))
< {"y":2}
-
> print(JSON.stringify('a'))
< "a"
-
> Object.prototype.x = function(t, p) { return p + 1 }
-
> try { JSON.parse('x'); print('parsed') } catch (e) { print(e.name) }
< SyntaxError
-
> Object.prototype.k = [ 16, false ]
-
> try { print(/\k/.test('5')) } catch (e) { print(e.name) }
< SyntaxError
-
