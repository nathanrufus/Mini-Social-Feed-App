import {__jacJsx, __jacSpawn} from "@jac-client/utils";
import { Router, Routes, Route, Navigate } from "@jac-client/utils";
import { Navigation } from "./Navigation.js";
import { LoginPage, SignupPage } from "./auth.js";
function app() {
  return __jacJsx(Router, {}, [__jacJsx(Navigation, {}, []), __jacJsx(Routes, {}, [__jacJsx(Route, {"path": "/login", "element": __jacJsx(LoginPage, {}, [])}, []), __jacJsx(Route, {"path": "/signup", "element": __jacJsx(SignupPage, {}, [])}, [])])]);
}
export { app };
