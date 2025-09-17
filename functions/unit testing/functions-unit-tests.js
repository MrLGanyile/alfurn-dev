/* eslint-disable*/
// after firebase-functions-test has been initialized
// relative path to functions code
// import myFunctions from '../index.js';
// const test = require("firebase-functions-test\n")({
require("firebase-functions-test")({
  // I'm not sure about the below line.
  databaseURL: "https://alfurn-dev.firebaseio.com",
  storageBucket: "alfurn-dev.firebasestorage.app",
  projectId: "alfurn-dev",
  // The path need to use '\\' instead of '/'.
}, "D:\\L Ganyile\\My Life And Co\\Alfurn-Dev\\alfurn_dev\\alfurn-dev-credentials.json",
);
