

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


db.employee.find({'job':{'$ne':['manager']}});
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