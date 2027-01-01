package util;

import java.sql.Connection;

public class TestDBConnection {

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		try {
			Connection con=DBUtil.getConnection();
			if (con==null) {
				System.out.println("Fail to connect");
			}else {
				System.out.println("Connected Successfully");
			}
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}

}
