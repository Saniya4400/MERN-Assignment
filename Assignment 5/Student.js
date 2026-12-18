const students = [
    {
        id:1,
        name:"Rahul Patil",
        email:"rahul@gmail.com",
        course:"MERN Stack",
        marks:85,
        city:"Pune",
        isactive:true,


    },

     {
        id:2,
        name:"Priya Sharma",
        email:"priya@gmail.com",
        course:"java",
        marks:92,
        city:"Mumbai",
        isactive:true,


    },

     {
        id:3,
        name:"Amit Deshmukh",
        email:"amit@gmail.com",
        course:"Python",
        marks:68,
        city:"Pune",
        isactive:false,


    },

     {
        id:4,
        name:"Sneha Joshi",
        email:"sneha@gmail.com",
        course:"MERN Stack",
        marks:75,
        city:"Nashik",
        isactive:true,


    },

     {
        id:5,
        name:"Rohan Shinde",
        email:"rohan@gmail.com",
        course:"Java",
        marks:55,
        city:"Mumbai",
        isactive:true,


    },
     {
        id:6,
        name:"Neha Pawar",
        email:"neha@gmail.com",
        course:"Python",
        marks:88,
        city:"Pune",
        isactive:true,


    },


];

// Perform the Following Operations
// 1. Display all student records

console.log(students);

// 2. Display only the name, email and course of each student using the map() method.

students.map((student)=>{
    console.log(student.name);
    console.log(student.email);
    console.log(student.course);
});


// 3. Display all students enrolled in the MERN Stack course using the filter() method

const mernstudents=students.filter((s)=>s.course==="MERN Stack")
console.log(mernstudents)

// 4. Display all students who have scored more than 75 marks using the filter() method
students.filter((s) => s.marks>75)
.forEach((s) => console.log(s))


// 5. Find the student whose ID is 3 using the find() method.


const studentWithId3 = students.find(student => student.id === 3);
console.log(studentWithId3)

//6. Sort students by their marks in descending order using the sort() method.

const sortedStudents = students.toSorted((a, b) => b.marks - a.marks);

console.log(sortedStudents);

// 7. Display the names of all students in uppercase using the map() method.


const upperCaseNames = students.map(student => student.name.toUpperCase());
console.log(upperCaseNames);