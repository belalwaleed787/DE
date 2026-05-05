use AI



//1.Find documents where the "tags" field exists
db.inventory.find({tags:{$exists:true}})



//2.Find documents where the "tags" field does not contain values "ssl" or "security."

db.inventory.find({tags:{$nin:["ssl" ,"security"]}})



//3.Find documents where the "qty" field is equal to 85.

db.inventory.find({qty:{$eq:85}})



//4.Find documents where the "tags" array contains all of the values [ssl, security] using the `$all` operator.

db.inventory.find({tags:{$all:["ssl" ,"security"] , size:2}},{tags:1})


//a) if i want to only find those values i can just replace all with in because in find each value away from other not like all which it have to find
// the values togther in the same tag



//5.Update the "item" field in the "paper" document, update "size.uom" to "meter" and using the `$currentDate` operator.
//a)
db.inventory.updateOne({item:"paper" },
{
   $set:{
       item:"laptopDevice",
        "size.uom":"meter" 
   },
   $currentDate:{
       InsertedTime:true
   },
   $setOnInsert:{
       dataSource:"todayRegister"
   }
   
}  ,
{
    upsert:true
}
)

db.inventory.find({"size.uom":"meter"})

db.inventory.insertOne({name:"belal"})
db.inventory.find({name:"belalWaleed"})
db.inventory.replaceOne({name:"belal"},{name:"belalWaleed",age:18,gender:"M"})

//using updateMany
db.inventory.updateMany({item:"paper" },{
   $set:{
       item:"laptopDevice",
        "size.uom":"meter" 
   },
   $currentDate:{
       InsertedTime:true
   },
   $setOnInsert:{
       dataSource:"todayRegister"
   }
   
}  ,
{
    upsert:true
}    
)

//using replaceOne

db.inventory.replaceOne({item:"paper"},{
     "_id" : ObjectId(),
    "item" : "laptopDevice",
    "qty" : NumberInt(100),
    "size" : {
        "h" : 8.5,
        "w" : NumberInt(11),
        "uom" : "meter"
    },
    "status" : "D",
    "dataSource": "todayRegister",
    InsertedTime:new Date()
    
}
,{
    upsert:true
})




//6.Insert a document with incorrect field names "neme" and "ege," then rename them to "name" and "age."

db.inventory.insertOne({neme:"belal",ege:33})

db.inventory.updateMany({},{
    $rename:{
        "neme":"name",
        "ege":"age"
    }
})




//7.Try to reset any document field using the `$unset` function.


db.inventory.updateOne({name:"belal"},{
    $unset:{
        name:""
    }
})

db.inventory.find({age:{$exists:true}})


//8.Try update operators like `$inc`, `$min`, `$max`, and `$mul` to modify document fields.

db.inventory.find({age:{$exists:true}})
db.inventory.find({})

//1.inc
db.inventory.updateOne({age:33},{
    $inc:{age:2}
})

db.employees.find({})
db.employees.updateOne({},{
    $inc:{age:22}
})


//2.min

db.inventory.updateOne({age:55},{
    $min:{age:20}
})

db.employees.find({})
db.employees.updateOne({},{
    $min:{overtime:2}
})

//3.max
db.inventory.updateOne({age:20},{
    $max:{age:55}
})

db.employees.find({})
db.employees.updateOne({},{
    $max:{salary:100000}
})

//4.mul
db.inventory.updateOne({age:55},{
    $mul:{age:2}
})

db.orders.find({})
db.orders.updateOne({},{
    $mul:{price:20,price: 1.1}

})




//9.Calculate the total revenue for product from sales collection documents within the date range '01-01-2020' to '01-01-2023' and then sort them in descending order by total revenue.
//a.	Total Revenue=  Sum (Quantity * Price)

db.sales.aggregate([
{
    $match:{
        date:{$gte:ISODate("2020-01-01"),$lte:ISODate("2023-01-01")}
    }
   
    
},
 {$group:{
        _id:"$date",
        totalRevenue:{$sum:{$multiply:["$quantity", "$price"]}}
    }

 },
 {
     $sort:{totalRevenue:-1}
 }
])

//10.Calculate the average salary for employees for each department from the employee’s collection.

db.employees.aggregate([{
    $group:{
        _id: "$department",
        avg: { $avg: "$salary" }
    }
}])




//11.Use likes Collection to calculate max and min likes per title

db.likes.find({})
db.likes.aggregate([

    {
        $group: {
            _id: "$title", 
            maxLikes: {$max: "$likes"},
            minLikes:{$min:"$likes"} 
        }
    }

])

