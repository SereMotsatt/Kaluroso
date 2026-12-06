<center>
    <img alt="Kal Logo" src="./kaluroso_logo.svg">
    <h1>Kaluroso</h1>
</center>

Kaluroso is a fork of Kal, an interpreted programming that aims to combine different programming paradigms together to provide best developer experience possible.

Features of fork:
* Windows compatible.
* New native functions.

Striking features ([Kal](https://github.com/KILLinefficiency/Kal)):

* **Lightweight:** Fast with extremely low memory usage. Kal takes care of garbage collection.
* **Dynamic:** No boundaries on types. Reassign a variable to a value of a completely different type.
* **Procedural:** Abstract your code into reusable functions and split them across files.
* **Batteries Included:** There is no separate standard library. All features are interpreter intrinsic.
* **Package Management:** Manage third party / reusable packages centrally and share them across projects.
* **Embeddable:** Embed Kal into existing C++, Python and JavaScript applications seamlessly via official
bindings.
* **Independent:** Kal is written completely from ground up without utilizing any third party library.

<hr />

## Installation

Installing Kaluroso is straightforward, clone the repository...

```
git clone --depth=1 https://www.github.com/SereMotsatt/Kaluroso
```

...and compile. (install not recomended for now).

```bash
$ cd Kal
$ ./build.sh compile
```

but, if you are Windows user then excecute kalcompile.bat and open bin folder.

<hr />

## Usage

Write a Kal program `sort.kal`...

```
fn sort -> data {
    var i = 0.

    loop i < $(len data) {
        var j = i.

        loop j < $(len data) {
            if data[i] > data[j] {
                var [data[i], data[j]]
                    = [data[j], data[i]].
            }
            j = j + 1.
        }

        i = i + 1.
    }

    <- data.
}

:sort [3, 1, 5, 4, 2] -> data.
stdout "Sorted:  " data "\n".
```

...and run it.

```bash
$ kal sort.kal
```

<hr />

## Matrix and microbenchmarks.

```
pause dialog "Test, function matrix using function vec native.".

fn matrix -> a, b {
	out = [].
	i = 0.
	vec a -> temp.
	loop i < b {
		push out temp.
		i = i + 1.
	}
	<- out.
}

:matrix 9 4 -> mat.
stdout mat "\n".
pause dialog "Test, using vec non-native, 100000 iterations.".

fn vec_kal -> n {
	out = [].
	i = 0.
	loop i < n {
		push out 0.
		i = i + 1.
	}
	<- out.
}

:vec_kal 100000 -> v1.
stdout v1 "\n".

pause dialog "Test, using vec native, 100000 iterations.".

vec 100000 -> v2.
stdout v2 "\n".

pause dialog.
```

<hr />

# Random Int test (randint have a bug of crash for negative number arg and bug with loop)
```
nnum = -100
randint 25 -> rnum1.
randint 0 60 -> rnum2.
randint nnum 10 -> rnum3.
stdout rnum1 "\n" rnum2 "\n" rnum3.
pause dialog.
```

<hr />


## Human Touch?

I’m still a student; I only use Gemini to ask about things I need to know.

<hr />

## Related Repositories

* [Kal](https://github.com/KILLinefficiency/Kal) - Core Kal Interpreter.