import React from 'react'
import { useNavigate } from "react-router-dom";
import './Login.js'

const Navbar = () => {

  const navigate = useNavigate();

  const handleLogout = () => {
    // Optional: clear auth data
    // localStorage.removeItem("token");

    navigate("/"); // redirect to login page
  };

  return (
    <div className='navbar'>
        <div className='container'>

            <div className='logo'>Online Complaint and Grievance Portal</div>
            <div className='links'>
                <span>Complaint</span>
                <span>Status</span>
                <button onClick={handleLogout}>Logout</button>
            </div>

        </div>
        
    </div>

  )
}

export default Navbar