### --- Create Database

> use db530pm;
< switched to db db530pm
> show collections;
< student


### --- Create Collection

> db.createCollection("student")
< { ok:1 }
> show collections;
< student 


> db.student.insertOne({'rollno':1,'name':'naresh','course':'python'});
< {
  acknowledged: true,
  insertedId: ObjectId('6b1eccdc422af680b47a5d1f')
  }


> db.student.insertMany([{'rollno':102,'name':'ramesh'},{'rollno':103,'name':'rajesh'}]);
< {
  acknowledged: true,
  insertedIds: {
    '0': ObjectId('6b1ecddb422af680b47a5d20'),
    '1': ObjectId('6b1ecddb422af680b47a5d21')
              }
 }


> db.student.find();
{
  _id: ObjectId('6b1aef9aec5fcec00c1e843b'),
  rollno: 1,
  name: 'naresh',
  course: 'python'
}
{
  _id: ObjectId('6b1ecddb422af680b47a5d20'),
  rollno: 102,
  name: 'ramesh'
}
{
  _id: ObjectId('6b1ecddb422af680b47a5d21'),
  rollno: 103,
  name: 'rajesh'
}



> db.createCollection("employee");
{ ok: 1 }
> show collections;
employee
student
> db.createCollection("marks");
{ ok: 1 }
> show collections;
employee
marks
student

> ##--- using IDLE (Connection to MongoDB):

import pymongo
cn=pymongo.MongoClient("mongodb://localhost:27017")
print("connected")
db=cn["db530pm"]
print(db)
collection=db['student']
print("collection")
rollno=int(input("enter rollno :"))
name =input("enter name :")
course=input("enter course :")
x = collection.insert_one({'rollno':rollno,'name':name,'course':course})
print(x)


> output:

connected
Database(MongoClient(host=['localhost:27017'], document_class=dict, tz_aware=False, connect=True), 'db530pm')
collection
enter rollno :106
enter name :kishore
enter course :java
InsertOneResult(ObjectId('6b1ed7dccb15752495ebf3f0'), acknowledged=True)




db.employee.insertOne({'empno':1,'ename':'naresh','job':'manager'});
{
  acknowledged: true,
  insertedId: ObjectId('6b1eda1a422af680b47a5d22')
}
db.employee.insertOne({'empno':2,'ename':'suresh','job':'clerk'});
{
  acknowledged: true,
  insertedId: ObjectId('6b1eda35422af680b47a5d23')
}


## --- find() ---

db.employee.find({},{'empno':1,'ename':1});
{
  _id: ObjectId('6b1eda1a422af680b47a5d22'),
  empno: 1,
  ename: 'naresh'
}
{
  _id: ObjectId('6b1eda35422af680b47a5d23'),
  empno: 2,
  ename: 'suresh'
}
db.employee.find({},{'job':1});
{
  _id: ObjectId('6b1eda1a422af680b47a5d22'),
  job: 'manager'
}
{
  _id: ObjectId('6b1eda35422af680b47a5d23'),
  job: 'clerk'
}
db.employee.find({},{'job':0});
{
  _id: ObjectId('6b1eda1a422af680b47a5d22'),
  empno: 1,
  ename: 'naresh'
}
{
  _id: ObjectId('6b1eda35422af680b47a5d23'),
  empno: 2,
  ename: 'suresh'
}
db.employee.find({'job':'manager'});
{
  _id: ObjectId('6b1eda1a422af680b47a5d22'),
  empno: 1,
  ename: 'naresh',
  job: 'manager'
}

## --- findOne() --

db.employee.findOne();
{
  _id: ObjectId('6b1eda1a422af680b47a5d22'),
  empno: 1,
  ename: 'naresh',
  job: 'manager'
}
db.employee.findOne({'job':'manager'});
{
  _id: ObjectId('6b1eda1a422af680b47a5d22'),
  empno: 1,
  ename: 'naresh',
  job: 'manager'
}
















