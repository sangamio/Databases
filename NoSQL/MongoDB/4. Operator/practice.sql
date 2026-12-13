

db.employee.find({'job':{'$eq':'manager'}});
{
  _id: ObjectId('6b1eda1a422af680b47a5d22'),
  empno: 1,
  ename: 'naresh',
  job: 'manager'
}


db.employee.find({'job':{'$in':['manager','clerk']}});
{
  _id: ObjectId('6b1eda1a422af680b47a5d22'),
  empno: 1,
  ename: 'naresh',
  job: 'manager'
}
{
  _id: ObjectId('6b1eda35422af680b47a5d23'),
  empno: 2,
  ename: 'suresh',
  job: 'clerk'
}


db.employee.find({'sal':{'$lt':50000}})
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
db.employee.find({'sal':{'$gt':50000}})
{
  _id: ObjectId('6b1eda1a422af680b47a5d22'),
  empno: 1,
  ename: 'naresh',
  job: 'manager',
  deptno: 10,
  sal: 90000
}
db.employee.find({'sal':{'$gt':30000,'$lt':980000}});
{
  _id: ObjectId('6b1eda1a422af680b47a5d22'),
  empno: 1,
  ename: 'naresh',
  job: 'manager',
  deptno: 10,
  sal: 90000
}
{
  _id: ObjectId('6b1eda35422af680b47a5d23'),
  empno: 2,
  ename: 'suresh',
  job: 'clerk',
  deptno: 10,
  sal: 35000
}
