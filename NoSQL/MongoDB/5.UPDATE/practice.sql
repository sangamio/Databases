
db.employee.updateOne({},{'$set':{'sal':20000}})
{
  acknowledged: true,
  insertedId: null,
  matchedCount: 1,
  modifiedCount: 1,
  upsertedCount: 0
}
db.employee.find()
{
  _id: ObjectId('6b1eda1a422af680b47a5d22'),
  empno: 1,
  ename: 'naresh',
  job: 'manager',
  deptno: 10,
  sal: 20000
}
{
  _id: ObjectId('6b1eda35422af680b47a5d23'),
  empno: 2,
  ename: 'suresh',
  job: 'clerk',
  deptno: 10,
  sal: 35000
}
{
  _id: ObjectId('6b1ef1ed7c3cdc37ed91df3e'),
  empno: 3,
  ename: 'ramesh',
  job: 'hr',
  sal: 25000,
  deptno: 20
}



db.employee.updateOne({'job':'manager'},{'$set':{'sal':10000}})
{
  acknowledged: true,
  insertedId: null,
  matchedCount: 1,
  modifiedCount: 1,
  upsertedCount: 0
}
db.employee.find()
{
  _id: ObjectId('6b1eda1a422af680b47a5d22'),
  empno: 1,
  ename: 'naresh',
  job: 'manager',
  deptno: 10,
  sal: 10000
}
{
  _id: ObjectId('6b1eda35422af680b47a5d23'),
  empno: 2,
  ename: 'suresh',
  job: 'clerk',
  deptno: 10,
  sal: 35000
}
{
  _id: ObjectId('6b1ef1ed7c3cdc37ed91df3e'),
  empno: 3,
  ename: 'ramesh',
  job: 'hr',
  sal: 25000,
  deptno: 20
}



db.employee.updateMany({},{'$inc':{'sal':5000}})
{
  acknowledged: true,
  insertedId: null,
  matchedCount: 3,
  modifiedCount: 3,
  upsertedCount: 0
}
db.employee.find()
{
  _id: ObjectId('6b1eda1a422af680b47a5d22'),
  empno: 1,
  ename: 'naresh',
  job: 'manager',
  deptno: 10,
  sal: 15000
}
{
  _id: ObjectId('6b1eda35422af680b47a5d23'),
  empno: 2,
  ename: 'suresh',
  job: 'clerk',
  deptno: 10,
  sal: 40000
}
{
  _id: ObjectId('6b1ef1ed7c3cdc37ed91df3e'),
  empno: 3,
  ename: 'ramesh',
  job: 'hr',
  sal: 30000,
  deptno: 20
}



db.employee.updateMany({},{'$inc':{'sal':-2000}})
{
  acknowledged: true,
  insertedId: null,
  matchedCount: 3,
  modifiedCount: 3,
  upsertedCount: 0
}
db.employee.find()
{
  _id: ObjectId('6b1eda1a422af680b47a5d22'),
  empno: 1,
  ename: 'naresh',
  job: 'manager',
  deptno: 10,
  sal: 13000
}
{
  _id: ObjectId('6b1eda35422af680b47a5d23'),
  empno: 2,
  ename: 'suresh',
  job: 'clerk',
  deptno: 10,
  sal: 38000
}
{
  _id: ObjectId('6b1ef1ed7c3cdc37ed91df3e'),
  empno: 3,
  ename: 'ramesh',
  job: 'hr',
  sal: 28000,
  deptno: 20
}

# update salaries all managers

db.employee.updateMany({'job':'manager'},{'$inc':{'sal':3000}})
{
  acknowledged: true,
  insertedId: null,
  matchedCount: 1,
  modifiedCount: 1,
  upsertedCount: 0
}
db.employee.find()
{
  _id: ObjectId('6b1eda1a422af680b47a5d22'),
  empno: 1,
  ename: 'naresh',
  job: 'manager',
  deptno: 10,
  sal: 16000
}
{
  _id: ObjectId('6b1eda35422af680b47a5d23'),
  empno: 2,
  ename: 'suresh',
  job: 'clerk',
  deptno: 10,
  sal: 38000
}
{
  _id: ObjectId('6b1ef1ed7c3cdc37ed91df3e'),
  empno: 3,
  ename: 'ramesh',
  job: 'hr',
  sal: 28000,
  deptno: 20
}



# update salaries of all employee except managers

db.employee.updateMany({'job':{'$ne':'manager'}},{'$inc':{'sal':1000}})
{
  acknowledged: true,
  insertedId: null,
  matchedCount: 2,
  modifiedCount: 2,
  upsertedCount: 0
}
db.employee.find()
{
  _id: ObjectId('6b1eda1a422af680b47a5d22'),
  empno: 1,
  ename: 'naresh',
  job: 'manager',
  deptno: 10,
  sal: 16000
}
{
  _id: ObjectId('6b1eda35422af680b47a5d23'),
  empno: 2,
  ename: 'suresh',
  job: 'clerk',
  deptno: 10,
  sal: 39000
}
{
  _id: ObjectId('6b1ef1ed7c3cdc37ed91df3e'),
  empno: 3,
  ename: 'ramesh',
  job: 'hr',
  sal: 29000,
  deptno: 20
}

# update salaries of all managers, clerks

db.employee.updateMany({'job':{'$ne':['manager','clerk']}},{'$inc':{'sal':1000}})
{
  acknowledged: true,
  insertedId: null,
  matchedCount: 3,
  modifiedCount: 3,
  upsertedCount: 0
}
db.employee.find()
{
  _id: ObjectId('6b1eda1a422af680b47a5d22'),
  empno: 1,
  ename: 'naresh',
  job: 'manager',
  deptno: 10,
  sal: 17000
}
{
  _id: ObjectId('6b1eda35422af680b47a5d23'),
  empno: 2,
  ename: 'suresh',
  job: 'clerk',
  deptno: 10,
  sal: 40000
}
{
  _id: ObjectId('6b1ef1ed7c3cdc37ed91df3e'),
  empno: 3,
  ename: 'ramesh',
  job: 'hr',
  sal: 30000,
  deptno: 20
}

# replace one()

db.employee.replaceOne({'empno':1},{'empno':1,'ename':'naresh','job':'manager','sal':45000,'deptno':10})
{
  acknowledged: true,
  insertedId: null,
  matchedCount: 1,
  modifiedCount: 1,
  upsertedCount: 0
}
db.employee.find({'empno':1})
{
  _id: ObjectId('6b1eda1a422af680b47a5d22'),
  empno: 1,
  ename: 'naresh',
  job: 'manager',
  sal: 45000,
  deptno: 10
}

# delete one()
db.employee.deleteOne({'empno':8})
{
  acknowledged: true,
  deletedCount: 0
}
db.employee.find()
{
  _id: ObjectId('6b1eda1a422af680b47a5d22'),
  empno: 1,
  ename: 'naresh',
  job: 'manager',
  sal: 45000,
  deptno: 10
}
{
  _id: ObjectId('6b1eda35422af680b47a5d23'),
  empno: 2,
  ename: 'suresh',
  job: 'clerk',
  deptno: 10,
  sal: 40000
}
{
  _id: ObjectId('6b1ef1ed7c3cdc37ed91df3e'),
  empno: 3,
  ename: 'ramesh',
  job: 'hr',
  sal: 30000,
  deptno: 20
}

# deleteMany()

db.employee.deleteMany({})
{
  acknowledged: true,
  deletedCount: 3
}
db.employee.find()



# bulkWrite()

db.employee.bulkWrite([{insertOne:{'document':{'empno':1,'ename':'naresh'}}}])
{
  acknowledged: true,
  insertedCount: 1,
  insertedIds: {
    '0': ObjectId('6b203097b03d69fcc3354bb2')
  },
  matchedCount: 0,
  modifiedCount: 0,
  deletedCount: 0,
  upsertedCount: 0,
  upsertedIds: {}
}

db.student.bulkWrite([{insertOne:{'document':{'rollno':4,'name':'kiran'}}},{deleteOne:{'filter':{'rollno':1}}}])
{
  acknowledged: true,
  insertedCount: 1,
  insertedIds: {
    '0': ObjectId('6b2031cfb03d69fcc3354bb4')
  },
  matchedCount: 0,
  modifiedCount: 0,
  deletedCount: 1,
  upsertedCount: 0,
  upsertedIds: {}
}



db.student.bulkWrite([{insertOne:{'document':{'rollno':1,'name':'naresh'}}},{updateOne:{'filter':{'rollno':2},'update':{'$set':{'name':'kiran'}}}}])
{
  acknowledged: true,
  insertedCount: 1,
  insertedIds: {
    '0': ObjectId('6b2033d2b03d69fcc3354bb7')
  },
  matchedCount: 0,
  modifiedCount: 0,
  deletedCount: 0,
  upsertedCount: 0,
  upsertedIds: {}
}

