
import { useEffect,useState } from 'react';
import styles from  '../css/Booking.module.css'

import '../Admin Access/display.css'
import stylesBoxM from '../css/Home.module.css'

import Header from '../SemanticElements/Header'  
import NavigationBar from '../SemanticElements/NavBar';
import Footer from '../SemanticElements/Footer'
import {HandleGetList,addEntryRequest} from '../Helpers/HandleRequests' 

export default function ManageAdoptions(){
const [showWorkers, setShowWorkers] = useState([]); 
const [showHomes, setHomes] = useState([]); 
const [applicantId, setApplicantId] = useState(null)
const [message, setMessage] = useState('');
const [Display_allPrograms, setAllPrograms] = useState([])
const [loadingWorkers, setLoadingWorkers] = useState(true)
const [loadingPrograms, setLoadingPrograms] = useState(true)
const [loadingHomes, setLoadingHomes] = useState(true)
  
//Create a application
const [Application, setApplication] = useState({
  social_worker_id: '', //d
  program_id : '', //d
  foster_home_id: '',
  application_date: '', //d
  status: '',
  notes: '' //d

});

//-------Retrieve available users registred.---------------
useEffect(() => {
  const getAllSocialWorkers = async () => {
    try {
      const Workers_List = await HandleGetList('/getWorkers');
    setShowWorkers(Array.isArray(Workers_List) ? Workers_List : []);
    } catch (fetchError) {
      console.error(fetchError.message);
    setShowWorkers([]);
    setMessage(fetchError.message);
    } finally {
      setLoadingWorkers(false);
    }
  };

  getAllSocialWorkers();
}, []);
     //------------------Retrieve available programs---------------
  useEffect(() => {
      const fetchPrograms = async () => {
          try {
              const programsList = await HandleGetList('/getPrograms');
              setAllPrograms(Array.isArray(programsList) ? programsList : []);
          } catch (fetchError) {
              setMessage(fetchError.message);
              setAllPrograms([]);
          } finally {
              setLoadingPrograms(false);
          }
      };
      fetchPrograms();
  
  }, []);

     //------------------Retrieve current applicant---------------
  useEffect(() => {
      const getApplicant = async () => {
          try {
              const applicant = await HandleGetList('/getApplicant');
              const applicantRecord = Array.isArray(applicant) ? applicant[0] : applicant;
              setApplicantId(applicantRecord?.applicant_id ?? null);
          } catch (fetchError) {
              setMessage(fetchError.message);
              setApplicantId(null);
          }
      };
      getApplicant();
  }, []);

       //------------------Retrieve Homes ---------------
  useEffect(() => {
      const getHomes = async () => {
          try {
              const Homecare = await HandleGetList('/getFosterHomes');
              setHomes(Array.isArray(Homecare) ? Homecare : []);
          } catch (fetchError) {
              setMessage(fetchError.message);
              setHomes([]);
          } finally {
              setLoadingHomes(false);
          }
      };
      getHomes();
  }, []);



 async function MakeApplication(event) {
     event.preventDefault()
     setMessage('')

     if (!Application.social_worker_id || !Application.program_id || !Application.foster_home_id || !Application.application_date) {
       setMessage('Select a social worker, program, foster home, and application date.')
       return
     }

     if (!applicantId) {
       setMessage('Applicant details could not be found. Please update your account and try again.')
       return
     }

     try {
       const application = {
         ...Application,
         social_worker_id: Number(Application.social_worker_id),
         program_id: Number(Application.program_id),
         foster_home_id: Number(Application.foster_home_id)
       }
       await addEntryRequest(application,'/makeAplication')
       
       setApplication({
       social_worker_id: '',
       program_id: '',
       foster_home_id: '',
       application_date: '',
       status: '',
       notes: ''
       })
       setMessage('Application made successfully.')
     } catch (error) {
       setMessage(error.message)
     }
  }

  return (
    <>
      <NavigationBar />
      <main className="dashboard">
      <Header
        eyebrow="Our Foster Homes"
        title="Adoption Options."
        description="Our foster homes provide a safe, loving, and supportive environment for children who need temporary care and protection."
      />
  
       <section>

       </section>
              <form>
      <label className={styles.DisplayLabel}>Book adoption. </label>
    </form>
       <section className={styles.forms}>
 {/*-----------------------make appointments--------------  */}
       <form onSubmit={MakeApplication} className={styles.fosterHomesContainer}>

  <div className={styles.fosterHomeCard}>
    <h2>Social Worker</h2>
    <p>
   Select a social worker who is available to assist
    you with your adoption journey and appointment.
    </p>
<select
required
value={Application.social_worker_id}
  onChange={(e) => setApplication((current) => ({ ...current, social_worker_id: e.target.value }))}
  style={{width: '200px',padding: '19px',borderRadius: '11px',border: '1px solid #ccc', cursor: 'pointer'}}
>
    <option value="">
    Select Social Worker
  </option>
  {showWorkers.map((worker) => (
    <option key={worker.social_worker_id} value={worker.social_worker_id}>
      {worker.worker_name || 'Social worker'}
      {worker.s_specialisation ? ` (${worker.s_specialisation})` : ''}
    </option>
  ))}
  {loadingWorkers && <option value="" disabled>Loading social workers...</option>}
  {!loadingWorkers && showWorkers.length === 0 && <option value="" disabled>No social workers available</option>}
</select>
  </div>
 <div className={styles.fosterHomeCard}>
    <h2>Program</h2>
    <p>
      Our programs are designed to provide children and families with
       the support, care, and guidance they need throughout the 
       adoption and foster care journey.
    </p>
<select
required
value={Application.program_id}
  onChange={(e) => setApplication((current) => ({ ...current, program_id: e.target.value }))}
  style={{width: '200px',padding: '19px',borderRadius: '11px',border: '1px solid #ccc', cursor: 'pointer'}}
>
    <option value="">
    Select Program.
  </option>
  {Display_allPrograms.map((worker) => (
    <option key={worker.program_id} value={worker.program_id}>
      {worker.ad_name}
    </option>
  ))}
  {loadingPrograms && <option value="" disabled>Loading programs...</option>}
  {!loadingPrograms && Display_allPrograms.length === 0 && <option value="" disabled>No programs available</option>}
</select>
  </div>

  <div className={styles.fosterHomeCard}>
    <h2>Foster home</h2>
    <p>
      Choose the foster home for your application.
    </p>
<select
  required
  value={Application.foster_home_id}
  onChange={(e) => setApplication((current) => ({ ...current, foster_home_id: e.target.value }))}
  style={{width: '200px',padding: '19px',borderRadius: '11px',border: '1px solid #ccc', cursor: 'pointer'}}
>
    <option value="">
    Select Foster Home.
  </option>
  {showHomes.map((home) => (
    <option key={home.foster_home_id} value={home.foster_home_id}>
      {home.fh_name || 'Foster home'}
      {home.fh_available_spaces != null ? ` (${home.fh_available_spaces} spaces)` : ''}
    </option>
  ))}
  {loadingHomes && <option value="" disabled>Loading foster homes...</option>}
  {!loadingHomes && showHomes.length === 0 && <option value="" disabled>No approved homes with available spaces</option>}
</select>
  </div>

  <div className={styles.fosterHomeCard}>
    <h2>Date</h2>
    <p>
      Select a convenient date for your appointment with our 
      social worker.
    </p>
          <div>
               <label htmlFor="ChildDOB"></label>
               <input
                required
                value={Application.application_date}
              onChange={(e) => setApplication((current) => ({ ...current, application_date: e.target.value }))}
                 type="date"
                 id="ChildDOB"
                 min={new Date().toISOString().split('T')[0]}
                style={{width: '200px',padding: '19px',borderRadius: '11px',border: '1px solid #ccc'}} 
               />
             </div>
  </div>

  <div className={styles.fosterHomeCard}>
    <h2>Adoption notes</h2>
    <p>
      Do you have any special request for the appointments.
    </p>

        <label htmlFor="appointment-notes">Additional notes</label>
        <textarea
          id="application-notes"
          name="notes"
          value={Application.notes}
          onChange={(e) => setApplication((current) => ({ ...current, notes: e.target.value }))}
          rows={4}
          style={{width: '100%',maxWidth: '420px', height: '170px', padding: '12px', borderRadius: '11px', border: '1px solid #ccc', resize: 'vertical'}}
        />
  </div>
  {message && <p role="alert" style={{width: '100%', margin: '8px 0', color: message.includes('successfully') ? '#176b3a' : '#a12622'}}>{message}</p>}
  <button type="submit" className="pressBtn">Enter</button>
</form>   
 {/*------------------end appointments-----------------  */}           
             </section>

           <section>
    
      <div className={stylesBoxM.sectionHeader}>
        <h1></h1>
         <h1>Meet Our Social Workers</h1>
      <p >
        Our social workers play an important role in supporting children and prospective
         adoptive parents. They help applicants understand the adoption
          process, conduct assessments, provide guidance, and support 
          families through important decisions.

       If you have questions about adoption or would like assistance with your application,
        you can arrange an appointment with one of our social workers.
      </p>
    </div>

       </section>
      
      </main>
      <Footer />
    </>
  )
}
