\<!DOCTYPE html>

\<html> \<head>     \<title>Student Marks System\</title>

```
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #eaf2f8;
        margin: 0;
        padding: 0;
    }

    h2 {
        text-align: center;
        color: #2c3e50;
        margin-top: 50px;
    }

    form {
        background-color: white;
        width: 350px;
        margin: 30px auto;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 0 10px gray;
    }

    input[type="text"],
    input[type="number"] {
        width: 100%;
        padding: 10px;
        margin-top: 8px;
        margin-bottom: 15px;
        border: 1px solid #ccc;
        border-radius: 5px;
        box-sizing: border-box;
    }

    input[type="submit"] {
        width: 100%;
        padding: 12px;
        background-color: #2980b9;
        color: white;
        border: none;
        border-radius: 5px;
        font-size: 16px;
        cursor: pointer;
    }

    input[type="submit"]:hover {
        background-color: #1a5276;
    }
</style>
```

\</head>

\<body>

```
<h2>Student Marks and Grade Calculation</h2>

<form action="result.jsp" method="post">

    Student Name:
    <input type="text" name="student_name" required>

    Roll Number:
    <input type="text" name="roll_number" required>

    Java Marks:
    <input type="number" name="java_marks" min="0" max="100" required>

    MySQL Marks:
    <input type="number" name="mysql_marks" min="0" max="100" required>

    Web Technology Marks:
    <input type="number" name="web_marks" min="0" max="100" required>

    <input type="submit" value="Calculate Result">

</form>
```

\</body> \</html>
