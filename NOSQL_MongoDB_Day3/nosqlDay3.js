use ITI_Mongo

//1.Provide the MongoDB code for enforcing JSON schema validation when creating a collection named "employees" 
//with required fields "name," "age" (min. 18), and "department" (limited to ["HR," "Engineering," "Finance"]).

db.createCollection("employees",{
    validator:{
        $jsonSchema:{
            bsonType:"object",
            title:"please Enter the required fields",
            required:["name","age","department"],
            properties:{
                name:{
                    bsonType:"string",
                    description:"the Name should be string"
                    
                },
                age:{
                    bsonType:"int",
                    minimum:18,
                    maximum:80,
                    description:"the age should be between 18 and 80"
                },
                department:{
                    bsonType:"string",
                    description:"the deparment should be string",
                    enum:["HR", "Engineering" ,"Finance"]

                }
            }
        }
    }
})


db.employees.insertOne({name:"belal",age:22,department:"HR"})



//2)
use Demo

db.createCollection("trainningCenter1",{
    validator:{
        $jsonSchema:{
            bsonType:"object",
            title:"please enter the required Data",
            required:["_id","fname","lname","age","address","status"],
            properties:{
                _id:{},
                fname:{
                    bsonType:"string"
                },
                lname:{
                    bsonType:"string"
                },
                age:{
                    bsonType:"int",
                    minimum:18,
                    maximum:80
                },
                address:{
                    bsonType:"string"
                },
                status:{
                    bsonType:"array"
                }
            }
        }
    }
})


db.createCollection("trainningCenter2",{
    validator:{
        $jsonSchema:{
            bsonType:"object",
            title:"please enter the required Data",
            required:["_id","fname","lname","age","address","status"],
            properties:{
                _id:{},
                fname:{
                    bsonType:"string"
                },
                lname:{
                    bsonType:"string"
                },
                age:{
                    bsonType:"int",
                    minimum:18,
                    maximum:80
                },
                address:{
                    bsonType:"string"
                },
                status:{
                    bsonType:"array"
                }
            }
        }
    }
})


var Data=[{_id:ObjectId(),fname:"belal",lname:"waleed",age:22,address:"ss",status:[1,2,3]},
{_id:ObjectId(),fname:"adel",lname:"ahmed",age:28,address:"ddd",status:[1,2,3]}]

db.trainningCenter1.insertOne({_id:5453,fname:"belal",lname:"waleed",age:22,address:"ss",status:[1,2,3]})
db.trainningCenter1.find({})
db.CenterB.insertOne(Data)
db.CenterB.find({})
//insertOne shows me an problem because i try insert using array to insertOne which refuse that not like insertMany which accept it

db.trainningCenter2.insertMany(Data)
db.trainningCenter2.find({})

//3)
db.trainningCenter2.find({age:{$exists:true}}).explain()

// here without index we by default anything differenet from id use collscan which means the engine scans every docuemnt to get
//the match result and with large collections this going to be slow

//4)
db.trainningCenter2.createIndex({age:1},{name:"IX_age"})
//now we create index on age which will be more faster because now we use IX_age which the index name and we use that index to retrive the 
//data we want

//5)
db.trainningCenter2.dropIndex("NameIndex")
db.trainningCenter2.createIndex({fname:1,lname:1},{name:"NameIndex"})

db.trainningCenter2.find({$and:[{fname:{$exists:true},lname:{$exists:true}}]})

db.trainningCenter2.find({$and:[{fname:{$exists:true},lname:{$exists:true}}]}).explain()

//6)
db.dropDatabase()


show dbs